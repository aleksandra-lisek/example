import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

const String groupsTableName = 'groups';
const String affirmationsTableName = 'affirmations';

class DatabaseHelper {
  static const _databaseVersion = 1;
  static const _databaseName = "add_affirmations.db";

  static Future<Database> open() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: (db, version) async {
        await _createGroupsTable(db);
        await _createAffirmationsTable(db);
      },
    );
  }

  Future<void> clearDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = '$dbPath/$_databaseName';
    await deleteDatabase(path);
  }

  static Future<void> _createGroupsTable(Database db) async {
    await db.execute('''
      CREATE TABLE $groupsTableName (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        description TEXT,
        userId TEXT NOT NULL,
        createdAt TEXT DEFAULT CURRENT_TIMESTAMP,
        updatedAt TEXT NOT NULL,
        isSynced INTEGER DEFAULT 0,
        isDeleted INTEGER DEFAULT 0,
        hasAffirmations INTEGER DEFAULT 0
      )
    ''');
  }

  static Future<void> _createAffirmationsTable(Database db) async {
    await db.execute('''
      CREATE TABLE $affirmationsTableName (
        id TEXT PRIMARY KEY,
        groupId TEXT NOT NULL,
        userId TEXT NOT NULL,
        title TEXT NOT NULL,
        createdAt TEXT DEFAULT CURRENT_TIMESTAMP,
        updatedAt TEXT NOT NULL,
        isSynced INTEGER DEFAULT 0,
        isDeleted INTEGER DEFAULT 0
      )
    ''');
  }
}
