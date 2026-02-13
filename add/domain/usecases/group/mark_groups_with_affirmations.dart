import 'package:fpdart/fpdart.dart';

import '../../../../error/failures.dart';
import '../../entities/group.dart';
import '../../repositories/group_repository.dart';

class MarkGroupsWithAffirmationsUseCase {
  final GroupRepository groupsRepository;
  final AffirmationRepository affirmationsRepository;

  MarkGroupsWithAffirmationsUseCase({
    required this.groupsRepository,
    required this.affirmationsRepository,
  });

  Future<Either<Failure, GroupEntity>> call(String groupId) async {
    final result = await groupsRepository.getGroupById(groupId);

    return result.fold((failure) => Left(failure), (group) async {
      if (group == null) {
        return Left(NotFoundFailure('Group not found'));
      }

      final affirmationsResult = await affirmationsRepository
          .getAffirmationsByUserAndGroup(
            userId: group.userId,
            groupId: group.id,
          );

      return affirmationsResult.fold((failure) => Left(failure), (
        affirmations,
      ) {
        final updatedGroup = group.copyWith(
          hasAffirmations: affirmations.isNotEmpty,
        );
        return Right(updatedGroup);
      });
    });
  }
}
