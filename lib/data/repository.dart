import 'package:sqflite/sqflite.dart';
import 'database.dart';
import 'data.dart';
//THe repository pattern is responsible for reading and writing and updating teh database
class TodoRepository {

  Future<void> insertTodo(Todo todo) async {
    final db = await TodoDatabase.database;

    await db.insert(
      'todos',
      todo.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Todo>> getTodos() async {
    final db = await TodoDatabase.database;

    final result = await db.query('todos');

    return result.map((e) => Todo.fromJson(e)).toList();
  }

  Future<void> deleteTodo(int id) async {
    final db = await TodoDatabase.database;

    await db.delete(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> updateTodo(Todo todo) async {
    final db = await TodoDatabase.database;

    await db.update(
      'todos',
      todo.toMap(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }
}