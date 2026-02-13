import '../../repositories/group_repository.dart';

class ClearSelectedGroupUseCase {
  final GroupRepository repository;
  ClearSelectedGroupUseCase(this.repository);
  Future<void> call() {
    return repository.clearSelectedGroup();
  }
}
