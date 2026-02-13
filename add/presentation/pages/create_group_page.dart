import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/group.dart';
import '../cubit/groups_cubit.dart';

class CreateGroupPage extends StatefulWidget {
  const CreateGroupPage({super.key});

  @override
  State<CreateGroupPage> createState() => _CreateGroupPageState();
}

class _CreateGroupPageState extends State<CreateGroupPage> {
  final _formKey = GlobalKey<FormState>();
  final _groupNameController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _groupNameController.dispose();
    _descriptionController.dispose();

    super.dispose();
  }

  Future<void> _addGroup(GroupModel group) async {
    if (mounted) {
      await context.read<GroupsCubit>().createGroup(group.toEntity());
    }
  }

  void _saveGroup(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      final groupName = _groupNameController.text;
      final description = _descriptionController.text;

      final userId = context.read<UserCubit>().currentUser?.uid;

      if (userId != null) {
        final group = GroupModel(
          id: UniqueKey().toString(),
          title: groupName,
          userId: userId,
          description: description.isNotEmpty ? description : '',
          updatedAt: DateTime.now(),
          createdAt: DateTime.now(),
        );
        _addGroup(group);

        context.pop();
      }

      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AppScaffold(
      title: l10n.createGroupTitle,
      backgroundImage: const AssetImage(BackgroundsLibrary.background5),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              style: const TextStyle(color: AppPallete.textColor),
              controller: _groupNameController,
              decoration: InputDecoration(labelText: l10n.groupNameLabel),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return l10n.groupNameRequired;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              style: const TextStyle(color: AppPallete.textColor),
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: l10n.groupDescriptionOptional,
              ),
              minLines: 3,
              maxLines: null,
            ),
          ],
        ),
      ),
      floatingActionButton: AppButton(
        type: ButtonType.primary,
        label: l10n.createGroupButtonLabel,
        onPressed: () => _saveGroup(context),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
