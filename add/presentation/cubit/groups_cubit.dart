import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/group.dart';
import '../../domain/usecases/usecases.dart';

part 'groups_state.dart';
part 'groups_cubit.freezed.dart';

@injectable
class GroupsCubit extends Cubit<GroupsState> {
  final CreateGroupUseCase _createGroupUseCase;
  final UpdateGroupUseCase _updateGroupUseCase;
  final DeleteGroupUseCase _deleteGroupUseCase;
  final GetGroupsUseCase _getGroupsUseCase;
  final MarkGroupsWithAffirmationsUseCase _markGroupsWithAffirmationsUseCase;

  GroupsCubit(
    this._createGroupUseCase,
    this._updateGroupUseCase,
    this._deleteGroupUseCase,
    this._getGroupsUseCase,
    this._markGroupsWithAffirmationsUseCase,
  ) : super(const GroupsState.initial());

  bool haveGroupsWithAffirmations() {
    return state.maybeWhen(
      loaded: (groups) => groups.any((group) => group.hasAffirmations == true),
      orElse: () => false,
    );
  }

  Future<void> createGroup(GroupEntity group) async {
    final previousState = state;
    state.maybeWhen(
      loaded: (groups) {
        emit(GroupsState.loaded([...groups, group]));
      },
      orElse: () {},
    );
    final result = await _createGroupUseCase(group);
    result.fold((failure) {
      emit(previousState);
      // rollback
      emit(GroupsState.error('Failed to create group: ${failure.message}'));
    }, (_) => emit(const GroupsState.success('Group created')));
    await refresh(group.userId);
  }

  Future<void> loadGroups(String userId) async {
    emit(const GroupsState.loading());
    final result = await _getGroupsUseCase(userId);

    result.fold(
      (failure) =>
          emit(GroupsState.error('Failed to load groups: ${failure.message}')),
      (groups) {
        if (groups.isEmpty) {
          emit(const GroupsState.empty());
        } else {
          emit(GroupsState.loaded(groups));
        }
      },
    );
  }

  Future<void> deleteGroup({
    required String groupId,
    required String userId,
  }) async {
    final previousState = state;
    state.maybeWhen(
      loaded: (groups) {
        emit(GroupsState.loaded(groups.where((g) => g.id != groupId).toList()));
      },
      orElse: () {},
    );
    final result = await _deleteGroupUseCase(groupId: groupId, userId: userId);
    result.fold((failure) {
      emit(previousState); // rollback
      emit(GroupsState.error('Failed to delete group: ${failure.message}'));
    }, (_) => emit(const GroupsState.success('Group deleted')));
    await refresh(userId);
  }

  Future<void> updateGroup(
    String groupId,
    GroupEntity updated,
    String userId,
  ) async {
    final previousState = state;
    state.maybeWhen(
      loaded: (groups) {
        final newGroups = groups
            .map((g) => g.id == groupId ? updated : g)
            .toList();
        emit(GroupsState.loaded(newGroups));
      },
      orElse: () {},
    );
    final result = await _updateGroupUseCase(id: groupId, groupData: updated);
    result.fold((failure) {
      emit(previousState);
      // rollback
      emit(GroupsState.error('Failed to update group: ${failure.message}'));
    }, (_) => emit(const GroupsState.success('Group updated')));
    await refresh(userId);
  }

  String? getGroupNameById(String groupId) {
    return state.maybeWhen(
      loaded: (groups) {
        final group = groups.firstWhere((g) => g.id == groupId);
        return group.title;
      },
      orElse: () => null,
    );
  }

  Future<void> markGroupWithAffirmations({
    required String groupId,
    required String userId,
  }) async {
    final updatedGroupResult = await _markGroupsWithAffirmationsUseCase(
      groupId,
    );
    final group = updatedGroupResult.fold(
      (failure) =>
          GroupsState.error('Failed to update group: ${failure.message}'),
      (group) => group,
    );
    if (group is GroupEntity) {
      await updateGroup(groupId, group, userId);
    }
  }

  Future<void> refresh(String userId) async {
    await loadGroups(userId);
  }
}
