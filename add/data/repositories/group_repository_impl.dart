import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fpdart/fpdart.dart';

import '../../../error/failures.dart';
import '../../../mixins/per_key_cache_mixin.dart';
import '../../../utils/utlis.dart';
import '../../domain/entities/group.dart';
import '../../domain/repositories/group_repository.dart';
import '../models/group.dart';
import '../services/group_firestore_service.dart';
import '../services/group_local_service.dart';
import 'groups_sync_engine.dart';

class GroupRepositoryImpl
    with PerKeyMapCacheMixin<String, GroupModel>
    implements GroupRepository {
  GroupRepositoryImpl(
    GroupRemoteService groupRemoteService,
    GroupLocalService groupLocalService,
    Connectivity connectivity, {
    Clock? clock,
    AppLogger? logger,
    GroupSyncEngine? syncEngine,
    Duration? minSyncInterval,
  }) : _remoteService = groupRemoteService,
       _localService = groupLocalService,
       _connectivity = connectivity,
       _clock = clock ?? SystemClock(),
       _logger = logger ?? DebugPrintLogger(),
       _syncEngine = syncEngine ?? const GroupSyncEngine(),
       _minSyncInterval = minSyncInterval ?? const Duration(seconds: 8) {
    _initConnectivityListener();
  }

  final GroupRemoteService _remoteService;
  final GroupLocalService _localService;
  final Connectivity _connectivity;
  final Clock _clock;
  final AppLogger _logger;
  final GroupSyncEngine _syncEngine;
  bool _isCurrentlyOnline = false;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  DateTime? _lastSyncAt;
  final Duration _minSyncInterval;

  final _selectedGroupController = StreamController<GroupEntity?>.broadcast();
  GroupEntity? _currentSelectedGroup;
  @override
  Stream<GroupEntity?> get selectedGroupStream =>
      _selectedGroupController.stream;
  @override
  GroupEntity? get currentSelectedGroup => _currentSelectedGroup;

  @override
  Future<void> selectGroup(GroupEntity group) async {
    _currentSelectedGroup = group;
    _selectedGroupController.add(group);
  }

  @override
  Future<void> clearSelectedGroup() async {
    _currentSelectedGroup = null;
    _selectedGroupController.add(null);
  }

  void _initConnectivityListener() {
    _connectivity.checkConnectivity().then((result) {
      _isCurrentlyOnline = !result.contains(ConnectivityResult.none);
    });
    _connectivitySub = _connectivity.onConnectivityChanged.listen((results) {
      _isCurrentlyOnline = !results.contains(ConnectivityResult.none);
    });
  }

  bool _isOnline() => _isCurrentlyOnline;

  bool _shouldSyncNow() {
    final last = _lastSyncAt;
    if (last == null) return true;
    return _clock.now().difference(last) > _minSyncInterval;
  }

  void dispose() {
    _connectivitySub?.cancel();
    _selectedGroupController.close();
    clearAllCache();
  }

  String _cacheKey(String userId) => userId;

  @override
  Future<Either<Failure, void>> createGroupDocument(GroupEntity group) async {
    try {
      final isOnline = _isOnline();
      final model = GroupModel.fromEntity(
        group,
      ).copyWith(isSynced: false, isDeleted: false, updatedAt: _clock.now());

      await _localService.insertGroup(model);

      final key = _cacheKey(model.userId);
      upsertItem(key, model.id, model);

      if (isOnline) {
        try {
          final syncedModel = model.copyWith(isSynced: true);
          await _remoteService.createGroupDocument(syncedModel);
          await _localService.markGroupAsSynced(model.id);
          upsertItem(key, model.id, syncedModel);
        } catch (e) {
          _logger.warn('Warning: Failed to upload group ${model.id}: $e');
        }
      }

      return const Right(null);
    } catch (e) {
      return Left(LocalDatabaseFailure('Failed to create group: $e'));
    }
  }

  @override
  Future<Either<Failure, List<GroupEntity>>> getGroupsByUser(
    String userId,
  ) async {
    try {
      final isOnline = _isOnline();
      final key = _cacheKey(userId);

      final cachedMap = getCachedMap(key);
      if (cachedMap != null) {
        final list = cachedMap.values.toList();

        if (isOnline && _shouldSyncNow()) {
          _lastSyncAt = _clock.now();
          unawaited(_syncLocalWithRemote(userId: userId, currentLocal: list));
        }

        return Right(
          list.where((g) => !g.isDeleted).map((m) => m.toEntity()).toList(),
        );
      }

      final localModels = await _localService.fetchGroups(userId: userId);

      final map = {for (final g in localModels) g.id: g};
      setCachedMap(key, map);

      if (isOnline && _shouldSyncNow()) {
        _lastSyncAt = _clock.now();
        unawaited(
          _syncLocalWithRemote(userId: userId, currentLocal: localModels),
        );
      }

      return Right(
        localModels
            .where((g) => !g.isDeleted)
            .map((m) => m.toEntity())
            .toList(),
      );
    } catch (e) {
      return Left(LocalDatabaseFailure('Failed to load groups: $e'));
    }
  }

  Future<void> _syncLocalWithRemote({
    required String userId,
    required List<GroupModel> currentLocal,
  }) async {
    const int remoteConcurrency = 5;
    try {
      final key = _cacheKey(userId);

      final unsynced = _syncEngine.selectUnsyncedToPush(currentLocal);
      for (var i = 0; i < unsynced.length; i += remoteConcurrency) {
        final chunk = unsynced.skip(i).take(remoteConcurrency).toList();
        await Future.wait(
          chunk.map((grp) async {
            try {
              await _remoteService.updateGroupDocument(grp);
              await _localService.markGroupAsSynced(grp.id);
              upsertItem(key, grp.id, grp.copyWith(isSynced: true));
            } catch (e) {
              _logger.error('Error pushing group ${grp.id}: $e');
            }
          }),
        );
      }

      List<GroupModel> remoteGroups = const [];
      try {
        remoteGroups = await _remoteService.getGroupsByUser(userId);
      } catch (e) {
        _logger.warn('Warning: Failed to pull remote groups: $e');
      }

      if (remoteGroups.isNotEmpty) {
        final safeToWrite = _syncEngine.computeRemoteWrites(
          currentLocal: currentLocal,
          remote: remoteGroups,
        );

        if (safeToWrite.isNotEmpty) {
          if (_localService.supportsBatchInsertOrReplace) {
            await _localService.insertOrReplaceGroups(safeToWrite);
          } else {
            for (final remote in safeToWrite) {
              try {
                await _localService.insertOrReplaceGroup(remote);
              } catch (e) {
                _logger.error('Error writing group ${remote.id}: $e');
              }
            }
          }

          final existing = getCachedMap(key) ?? {};
          final updated = Map<String, GroupModel>.from(existing);

          for (final g in safeToWrite) {
            updated[g.id] = g;
          }

          setCachedMap(key, updated);
        }
      }

      final softDeleted = _syncEngine.selectSoftDeletedToPush(currentLocal);
      if (softDeleted.isNotEmpty) {
        final deletedIds = <String>[];

        for (var i = 0; i < softDeleted.length; i += remoteConcurrency) {
          final chunk = softDeleted.skip(i).take(remoteConcurrency).toList();
          await Future.wait(
            chunk.map((g) async {
              try {
                await _remoteService.deleteGroupDocument(g.id);
                await _localService.deleteGroupById(g.id);
                deletedIds.add(g.id);
              } catch (e) {
                _logger.error('Error deleting group ${g.id}: $e');
              }
            }),
          );
        }

        if (deletedIds.isNotEmpty) {
          final existing = getCachedMap(key) ?? {};
          final updated = Map<String, GroupModel>.from(existing);

          for (final id in deletedIds) {
            updated.remove(id);
          }

          setCachedMap(key, updated);
        }
      }
    } catch (e) {
      _logger.error('Error in group sync: $e');
    }
  }

  @override
  Future<Either<Failure, void>> updateGroupDocument({
    required GroupEntity groupData,
    required String id,
  }) async {
    try {
      final isOnline = _isOnline();
      final model = GroupModel.fromEntity(
        groupData,
      ).copyWith(id: id, isSynced: false, updatedAt: _clock.now());

      await _localService.updateGroup(model);

      final key = _cacheKey(model.userId);
      upsertItem(key, model.id, model);

      if (isOnline) {
        try {
          await _remoteService.updateGroupDocument(model);
          await _localService.markGroupAsSynced(model.id);
          upsertItem(key, model.id, model.copyWith(isSynced: true));
        } catch (e) {
          _logger.warn('Warning: Failed to update group: $e');
        }
      }

      return const Right(null);
    } catch (e) {
      return Left(LocalDatabaseFailure('Failed to update group: $e'));
    }
  }

  @override
  Future<Either<Failure, GroupEntity?>> getGroupById(String groupId) async {
    try {
      final localModel = await _localService.fetchGroupById(groupId);
      if (localModel != null) {
        return Right(localModel.toEntity());
      } else {
        final remoteModel = await _remoteService.getGroupById(groupId);
        if (remoteModel != null) {
          await _localService.insertOrReplaceGroup(remoteModel);
          final key = _cacheKey(remoteModel.userId);
          upsertItem(key, remoteModel.id, remoteModel);
          return Right(remoteModel.toEntity());
        } else {
          return Right(null);
        }
      }
    } catch (e) {
      return Left(LocalDatabaseFailure('Failed to get group by ID: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteGroupDocument({
    required String groupId,
    required String userId,
  }) async {
    try {
      final isOnline = _isOnline();
      final key = _cacheKey(userId);

      // 1. Soft delete locally
      await _localService.softDeleteGroup(groupId);

      // 2. Mark soft-deleted in cache
      final existing = getCachedMap(key) ?? {};
      final updated = Map<String, GroupModel>.from(existing);

      if (updated.containsKey(groupId)) {
        updated[groupId] = updated[groupId]!.copyWith(
          isDeleted: true,
          isSynced: false,
          updatedAt: _clock.now(),
        );
      }

      setCachedMap(key, updated);

      // 3. If online → delete remote + hard delete local
      if (isOnline) {
        try {
          await _remoteService.deleteGroupDocument(groupId);
          await _localService.deleteGroupById(groupId);

          final cleaned = Map<String, GroupModel>.from(updated)
            ..remove(groupId);

          setCachedMap(key, cleaned);
        } catch (e) {
          _logger.warn('Warning: Failed to delete group: $e');
        }
      }

      return const Right(null);
    } catch (e) {
      return Left(LocalDatabaseFailure('Failed to delete group: $e'));
    }
  }
}
