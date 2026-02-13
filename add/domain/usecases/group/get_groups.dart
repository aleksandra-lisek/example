import 'package:fpdart/fpdart.dart';

import '../../../../error/failures.dart';
import '../../entities/group.dart';
import '../../repositories/group_repository.dart';

class GetGroupsUseCase {
  final GroupRepository repository;

  GetGroupsUseCase(this.repository);

  Future<Either<Failure, List<GroupEntity>>> call(String userId) {
    return repository.getGroupsByUser(userId);
  }
}
