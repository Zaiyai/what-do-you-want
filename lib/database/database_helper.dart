import 'package:flutter/widgets.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:what_do_you_want/models/goal.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = openDatabase(
    join(await getDatabasesPath(), 'goals.db'),
    onCreate: (db, version) {
      return db.execute(
        'CREATE TABLE goals('
          'id INTEGER PRIMARY KEY,' 
          'title TEXT,'
          'description TEXT,'
          'created_at INTEGER NOT NULL,'
          'updated_at INTEGER NOT NULL)',
      );
    },

    version: 1,
  );

  Future<void> insertGoal(Goal goal) async {
    final db = await database;

    await db.insert(
      'goals',
      goal.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}