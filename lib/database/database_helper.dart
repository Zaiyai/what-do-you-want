import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:what_do_you_want/models/goal.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await initializeDatabase();
    return _database!;
  }

  Future<Database> initializeDatabase() async {
    return openDatabase(
      join(await getDatabasesPath(), 'goals.db'),
      onCreate: (db, version) {
        return db.execute(
          'PRAGMA foreign_keys = ON;'

          'CREATE TABLE task_statuses ('
              'status TEXT PRIMARY KEY NOT NULL'
          ') WITHOUT ROWID;'

          'INSERT INTO task_statuses (status) VALUES (\'pending\'), (\'in_progress\'), (\'completed\');'
          'CREATE TABLE goals('
            'id TEXT PRIMARY KEY,' 
            'title TEXT,'
            'description TEXT,'
            'status TEXT NOT NULL DEFAULT \'pending\' REFERENCES task_statuses(status) ON UPDATE CASCADE,'
            'created_at INTEGER NOT NULL,'
            'updated_at INTEGER NOT NULL)',
        );
      },

      version: 1,
    );
  } 

  Future<void> insertGoal(Goal goal) async {
    final db = await database;

    await db.insert(
      'goals',
      goal.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Goal>> goals() async {
    final db = await database;
    final List<Map<String, Object?>> goalMaps = await db.query('goals');

    return [
      for (final {'id': id as String, 'title': title as String, 'description': description as String, 'status': status as String, 'created_at': createdAt as int, 'updated_at': updatedAt as int }
          in goalMaps)
        Goal(
          id: id, 
          title: title, 
          description: description,
          status: status,
          createdAt: createdAt,
          updatedAt: updatedAt),
    ];
  }
}