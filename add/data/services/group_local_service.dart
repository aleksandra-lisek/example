import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import '../models/group.dart';
import 'database_helper.dart';

class GroupLocalService {
  static final GroupLocalService instance = GroupLocalService._init();
  GroupLocalService._init();

  Database? _database;
  bool get supportsBatchInsertOrReplace => true;

  Future<Database> get database async =>
      _database ??= await DatabaseHelper.open();

  Future<void> close() async {
    await _database?.close();
    _database = null;
  }

  Future<int> insertGroup(GroupModel group) async {
    final db = await database;
    return await db.insert(
      groupsTableName,
      group.toSql(),
      conflictAlgorithm: ConflictAlgorithm.fail,
    );
  }

  Future<int> insertOrReplaceGroup(GroupModel group) async {
    final db = await database;
    return await db.insert(
      groupsTableName,
      group.toSql(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> insertOrReplaceGroups(List<GroupModel> groups) async {
    if (groups.isEmpty) return;
    final db = await database;
    await db.transaction((txn) async {
      final batch = txn.batch();
      for (final group in groups) {
        batch.insert(
          groupsTableName,
          group.toSql(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      await batch.commit(noResult: true);
    });
  }

  Future<GroupModel?> fetchGroupById(String id) async {
    final db = await database;
    final maps = await db.query(
      groupsTableName,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return maps.isNotEmpty ? GroupModel.fromSql(maps.first) : null;
  }

  Future<List<GroupModel>> fetchGroups({required String userId}) async {
    final db = await database;
    final maps = await db.query(
      groupsTableName,
      where: 'userId = ? AND isDeleted = ?',
      whereArgs: [userId, 0],
      orderBy: 'createdAt DESC',
    );
    return await compute(
      (maps) => maps.map((m) => GroupModel.fromSql(m)).toList(),
      maps,
    );
  }

  Future<int> updateGroup(GroupModel group) async {
    final db = await database;
    return await db.update(
      groupsTableName,
      group.toSql(),
      where: 'id = ?',
      whereArgs: [group.id],
    );
  }

  Future<int> markGroupsAsSynced(List<String> ids) async {
    if (ids.isEmpty) return 0;
    final db = await database;
    final placeholders = List.filled(ids.length, '?').join(',');
    final now = DateTime.now().toIso8601String();
    return await db.update(
      groupsTableName,
      {'isSynced': 1, 'updatedAt': now},
      where: 'id IN ($placeholders)',
      whereArgs: ids,
    );
  }

  Future<int> markGroupAsSynced(String id) async {
    final db = await database;
    return await db.update(
      groupsTableName,
      {'isSynced': 1, 'updatedAt': DateTime.now().toIso8601String()},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> softDeleteGroup(String id) async {
    final db = await database;
    return await db.update(
      groupsTableName,
      {
        'isDeleted': 1,
        'isSynced': 0,
        'updatedAt': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteGroupById(String id) async {
    final db = await database;
    return await db.delete(groupsTableName, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteGroupsByIds(List<String> ids) async {
    if (ids.isEmpty) return 0;
    final db = await database;
    final placeholders = List.filled(ids.length, '?').join(',');
    return await db.delete(
      groupsTableName,
      where: 'id IN ($placeholders)',
      whereArgs: ids,
    );
  }

  Future<int> purgeDeletedGroups() async {
    final db = await database;
    return await db.delete(
      groupsTableName,
      where: 'isDeleted = ?',
      whereArgs: [1],
    );
  }
}
