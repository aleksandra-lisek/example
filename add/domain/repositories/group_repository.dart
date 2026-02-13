import 'package:fpdart/fpdart.dart' hide Group;

import '../../../error/failures.dart';
import '../entities/group.dart';

abstract class GroupRepository {
  Future<Either<Failure, void>> createGroupDocument(GroupEntity groupData);
  Future<Either<Failure, void>> updateGroupDocument({
    required String id,
    required GroupEntity groupData,
  });
  Future<Either<Failure, void>> deleteGroupDocument({
    required String groupId,
    required String userId,
  });
  Future<Either<Failure, List<GroupEntity>>> getGroupsByUser(String userId);
  Future<Either<Failure, GroupEntity?>> getGroupById(String groupId);

  Stream<GroupEntity?> get selectedGroupStream;
  GroupEntity? get currentSelectedGroup;
  Future<void> selectGroup(GroupEntity group);
  Future<void> clearSelectedGroup();
}
