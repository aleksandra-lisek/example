part of 'groups_cubit.dart';

@freezed
class GroupsState with _$GroupsState {
  const factory GroupsState.initial() = GroupsInitial;
  const factory GroupsState.loading() = GroupsLoading;
  const factory GroupsState.loaded(List<GroupEntity> groups) = GroupsLoaded;
  const factory GroupsState.error(String message) = GroupsError;

  const factory GroupsState.success(String message) = GroupsSuccess;
  const factory GroupsState.selected(GroupEntity group) = GroupSelected;
  const factory GroupsState.empty() = GroupsEmpty;
}
