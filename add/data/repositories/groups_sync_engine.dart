import '../models/group.dart';

class GroupSyncEngine {
  const GroupSyncEngine();

  List<GroupModel> selectUnsyncedToPush(List<GroupModel> local) {
    return local
        .where((g) => g.isSynced == false && g.isDeleted == false)
        .toList();
  }

  List<GroupModel> selectSoftDeletedToPush(List<GroupModel> local) {
    return local.where((g) => g.isDeleted == true).toList();
  }

  List<GroupModel> computeRemoteWrites({
    required List<GroupModel> currentLocal,
    required List<GroupModel> remote,
  }) {
    final Map<String, GroupModel> localMap = {
      for (final g in currentLocal) g.id: g,
    };
    final List<GroupModel> safeToWrite = [];

    for (final remoteItem in remote) {
      final remoteSynced = remoteItem.copyWith(isSynced: true);
      final local = localMap[remoteSynced.id];

      if (local == null) {
        safeToWrite.add(remoteSynced);
        continue;
      }

      if (local.isSynced == false) {
        continue;
      }

      safeToWrite.add(remoteSynced);
    }

    return safeToWrite;
  }

  List<GroupModel> mergeCache({
    required List<GroupModel> existingCache,
    required List<GroupModel> remoteWrites,
    required List<String> deletedIds,
  }) {
    final Map<String, GroupModel> combined = {
      for (final g in existingCache) g.id: g,
    };
    for (final remote in remoteWrites) {
      combined[remote.id] = remote;
    }
    for (final deletedId in deletedIds) {
      combined.remove(deletedId);
    }
    return combined.values.toList();
  }
}
