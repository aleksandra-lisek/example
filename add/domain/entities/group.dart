import 'package:equatable/equatable.dart';

class GroupEntity extends Equatable {
  final String id, title, userId;
  final String description;
  final bool isSynced, isDeleted;
  final DateTime updatedAt;
  final DateTime? createdAt;
  final bool hasAffirmations;

  const GroupEntity({
    required this.id,
    required this.title,
    required this.userId,
    this.description = '',
    this.isSynced = false,
    this.isDeleted = false,
    required this.updatedAt,
    this.createdAt,
    this.hasAffirmations = false,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    userId,
    description,
    isSynced,
    isDeleted,
    updatedAt,
    createdAt,
    hasAffirmations,
  ];

  GroupEntity copyWith({
    String? id,
    String? title,
    String? userId,
    String? description,
    bool? isSynced,
    bool? isDeleted,
    DateTime? updatedAt,
    DateTime? createdAt,
    bool? hasAffirmations,
  }) {
    return GroupEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      userId: userId ?? this.userId,
      description: description ?? this.description,
      isSynced: isSynced ?? this.isSynced,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAt: updatedAt ?? this.updatedAt,
      createdAt: createdAt ?? this.createdAt,
      hasAffirmations: hasAffirmations ?? this.hasAffirmations,
    );
  }
}
