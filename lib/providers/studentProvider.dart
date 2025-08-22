import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_management_app/db/db.dart';
import 'package:student_management_app/model/student.dart';

// Provider to expose the student list
final studetProvider = StateNotifierProvider<StudentNotifier, List<Student>>((
  ref,
) {
  return StudentNotifier();
});

class StudentNotifier extends StateNotifier<List<Student>> {
  StudentNotifier() : super([]) {
    loadStudents();
  }

  //load all student data from databse
  Future<void> loadStudents() async {
    final dbHelper = DatabaseHelper();
    final students = await dbHelper.getAllStudents();
    state = students;
  }
}
