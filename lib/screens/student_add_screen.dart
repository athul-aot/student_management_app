import 'package:flutter/material.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  @override
  Widget build(BuildContext context) {
    String? selectedCourse;
    final courses = ["Python", "Flutter", "Fullstack"];
    return Scaffold(
      appBar: AppBar(title: Text("Add Student"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          // key: _formKey,
          child: Column(
            children: [
              TextFormField(
                // controller: _nameController,
                decoration: const InputDecoration(labelText: "Name"),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter name" : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                // controller: _ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Age"),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter age" : null,
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                hint: Text("Select course"),
                initialValue: selectedCourse,
                items: courses.map((course) {
                  return DropdownMenuItem(value: course, child: Text(course));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCourse = value;
                  });
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // if (_formKey.currentState!.validate()) {
                  //   // TODO: add/save functionality
                  //   ScaffoldMessenger.of(context).showSnackBar(
                  //     SnackBar(
                  //       content: Text(
                  //         widget.isEdit ? "Student updated!" : "Student added!",
                  //       ),
                  //     ),
                  //   );
                  //   Navigator.pop(context);
                  // }
                },
                child: Text(/*widget.isEdit ? "Update" :  */ "Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
