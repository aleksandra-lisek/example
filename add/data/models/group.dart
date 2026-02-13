// ignore_for_file: invalid_annotation_target

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../utils/converters.dart';
import '../../domain/entities/group.dart';

part 'group.freezed.dart';
part 'group.g.dart';

@freezed
abstract class GroupModel with _$GroupModel {
  const GroupModel._();

  const factory GroupModel({
    required String id,
    required String title,
    @Default('') String description,
    required String userId,
    @TimestampConverter()
    @JsonKey(name: 'updatedAt')
    required DateTime updatedAt,
    @TimestampConverter() @JsonKey(name: 'createdAt') DateTime? createdAt,
    @BoolToIntConverter() @Default(false) bool isSynced,
    @BoolToIntConverter() @Default(false) bool isDeleted,
    @Default(false) bool hasAffirmations,
  }) = _GroupModel;

  factory GroupModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    SnapshotOptions? options,
  ) {
    final data = snapshot.data();
    if (data == null) throw Exception("Missing snapshot data");
    return GroupModel.fromJson(data);
  }

  Map<String, dynamic> toFirestore() => toJson();

  factory GroupModel.fromJson(Map<String, dynamic> json) =>
      _$GroupModelFromJson(json);

  Map<String, dynamic> toSql() => {
    'id': id,
    'title': title,
    'description': description,
    'userId': userId,
    'createdAt': createdAt?.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'isSynced': isSynced ? 1 : 0,
    'isDeleted': isDeleted ? 1 : 0,
    'hasAffirmations': hasAffirmations ? 1 : 0,
  };

  factory GroupModel.fromSql(Map<String, dynamic> map) => GroupModel(
    id: map['id'] as String,
    title: map['title'] as String,
    description: map['description'] as String? ?? '',
    userId: map['userId'] as String,
    createdAt: map['createdAt'] != null
        ? DateTime.tryParse(map['createdAt'] as String)
        : null,
    updatedAt: DateTime.parse(map['updatedAt'] as String),
    isSynced: (map['isSynced'] as int) == 1,
    isDeleted: (map['isDeleted'] as int) == 1,
    hasAffirmations: (map['hasAffirmations'] as int?) == 1,
  );

  GroupEntity toEntity() => GroupEntity(
    id: id,
    title: title,
    userId: userId,
    description: description,
    updatedAt: updatedAt,
    isDeleted: isDeleted,
    isSynced: isSynced,
    createdAt: createdAt,
    hasAffirmations: hasAffirmations,
  );

  factory GroupModel.fromEntity(GroupEntity group) => GroupModel(
    id: group.id,
    title: group.title,
    userId: group.userId,
    description: group.description,
    updatedAt: group.updatedAt,
    isDeleted: group.isDeleted,
    isSynced: group.isSynced,
    createdAt: group.createdAt,
    hasAffirmations: group.hasAffirmations,
  );
}
