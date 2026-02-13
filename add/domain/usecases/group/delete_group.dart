import 'package:fpdart/fpdart.dart';

import '../../../../error/failures.dart';
import '../../repositories/group_repository.dart';

class DeleteGroupUseCase {
  final GroupRepository repository;

  DeleteGroupUseCase(this.repository);
  Future<Either<Failure, void>> call({
    required String groupId,
    required String userId,
  }) {
    return repository.deleteGroupDocument(groupId: groupId, userId: userId);
  }
}
