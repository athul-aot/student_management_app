import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_management_app/providers/studentProvider.dart';
import 'package:student_management_app/screens/student_add_screen.dart';

class StudentListScreen extends ConsumerWidget {
  const StudentListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final students = ref.watch(studetProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Student Manager"), centerTitle: true),
      body: students.isEmpty
          ? Center(child: Text("No students foud"))
          : ListView.builder(
              itemBuilder: (ctx, index) {
                final student = students[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    title: Text(
                      student.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "Age: ${student.age} | Course: ${student.course}",
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.edit, color: Colors.blue),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            // TODO: delete functionality
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("${student.name} deleted"),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
              itemCount: students.length,
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (ctx) => AddStudentScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
