import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/group.dart';
import '../cubit/groups_cubit.dart';

class GroupListPage extends StatelessWidget {
  const GroupListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final userId = context.select<UserCubit, String?>(
      (cubit) => cubit.currentUser?.uid,
    );

    if (userId != null) {
      context.read<GroupsCubit>().loadGroups(userId);
    }

    return AppScaffold(
      title: l10n.affirmationsLibraryTitle,
      backgroundImage: const AssetImage(BackgroundsLibrary.background4),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      leading: IconButton(
        onPressed: () => context.push(Routes.profile.path),
        icon: const Icon(Icons.person),
      ),
      floatingActionButton: AppButton(
        label: '',
        icon: Icons.add,
        type: ButtonType.icon,
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CreateGroupPage()),
        ),
      ),

      body: BlocConsumer<GroupsCubit, GroupsState>(
        listener: (context, state) {
          if (state is GroupsError) {
            showSnackBar(context, state.message, SnackBarType.error);
          }
          if (state is GroupsSuccess) {
            showSnackBar(context, state.message, SnackBarType.success);
          }
        },
        builder: (context, state) {
          debugPrint('GroupsState: $state');
          return state.when(
            initial: () => const Loader(),
            loading: () => GroupListPageSkeleton(),
            loaded: (groups) => _GroupList(groups: groups),
            selected: (group) => _GroupList(groups: [group]),
            error: (message) => Center(
              child: Text(
                message,
                style: const TextStyle(color: AppPallete.errorColor),
              ),
            ),
            success: (message) => Center(
              child: Text(
                message,
                style: const TextStyle(color: AppPallete.successColor),
              ),
            ),
            empty: () => Center(
              child: Text(
                l10n.noGroupsCreatePrompt,
                style: const TextStyle(color: AppPallete.lightTextColor),
                textAlign: TextAlign.center,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _GroupList extends StatefulWidget {
  final List<GroupEntity> groups;

  const _GroupList({required this.groups});

  @override
  State<_GroupList> createState() => _GroupListState();
}

class _GroupListState extends State<_GroupList> {
  Future<void> _removeGroups(String groupId, String userId) async {
    await context.read<GroupsCubit>().deleteGroup(
      groupId: groupId,
      userId: userId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final userId = context.read<UserCubit>().currentUser?.uid ?? '';
    return Column(
      children: [
        if (widget.groups.isNotEmpty)
          Center(
            child: Text(
              l10n.tapGroupViewAffirmations,
              style: const TextStyle(
                fontSize: 16,
                color: AppPallete.lightTextColor,
              ),
            ),
          ),

        const SizedBox(height: 20),
        Expanded(
          child: widget.groups.isEmpty
              ? Center(
                  child: Text(
                    l10n.noGroupsCreatePrompt,
                    style: Theme.of(context).textTheme.titleSmall,
                    textAlign: TextAlign.center,
                  ),
                )
              : _List(
                  groups: widget.groups,
                  onRemove: (groupId) async =>
                      await _removeGroups(groupId, userId),
                  onGroupTap: (GroupEntity group) async {
                    await GoRouter.of(context).pushNamed(
                      Routes.affirmationList.name,
                      extra: group.title,
                      pathParameters: {'groupId': group.id},
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _List extends StatelessWidget {
  final List<GroupEntity> groups;
  final Function(GroupEntity) onGroupTap;
  final Function(String) onRemove;

  const _List({
    required this.groups,
    required this.onGroupTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: groups.length,
      itemBuilder: (context, index) {
        final group = groups[index];

        return Container(
          key: ValueKey(group.id),
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ListWidget(
            isRemoveButton: true,
            isExtraAction: true,
            onRemove: () => onRemove(group.id),
            text: group.title,
            onPressed: () => onGroupTap(group),
          ),
        );
      },
    );
  }
}
