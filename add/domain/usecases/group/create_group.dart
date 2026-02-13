import 'package:fpdart/fpdart.dart';

import '../../../../error/failures.dart';
import '../../entities/group.dart';
import '../../repositories/group_repository.dart';

class CreateGroupUseCase {
  final GroupRepository repository;

  CreateGroupUseCase(this.repository);

  Future<Either<Failure, void>> call(GroupEntity group) {
    return repository.createGroupDocument(group);
  }
}
