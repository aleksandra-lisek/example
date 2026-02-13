import 'package:fpdart/fpdart.dart';

import '../../../../error/failures.dart';
import '../../entities/group.dart';
import '../../repositories/group_repository.dart';

class UpdateGroupUseCase {
  final GroupRepository repository;

  UpdateGroupUseCase(this.repository);

  Future<Either<Failure, void>> call({
    required String id,
    required GroupEntity groupData,
  }) {
    return repository.updateGroupDocument(id: id, groupData: groupData);
  }
}
