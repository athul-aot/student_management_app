import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:student_management_app/model/student.dart';

class DatabaseHelper {
  Database? _db;
  //open or create the db
  Future<Database> openDB() async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'students.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE students(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            age INTEGER NOT NULL,
            course TEXT NOT NULL
          )
        ''');
      },
    );
    return _db!;
  }

  //insert new student
  Future insertStudent(Student student) async {
    final db = await openDB();
    return db.insert('student', student.toMap());
  }

  //get all students
  Future getAllStudents() async {
    final db = await openDB();
    final rows = await db.query('students');
    return rows.map((r) => Student.fromMap(r)).toList();
  }

  //update student
  Future updateStudent(Student student) async {
    final db = await openDB();
    return db.update(
      'students',
      student.toMap(),
      where: 'id = ?',
      whereArgs: [student.id],
    );
  }

  //delete student
  Future deleteStudet(int id) async {
    final db = await openDB();
    return db.delete('students', where: 'id = ?', whereArgs: [id]);
  }
}
