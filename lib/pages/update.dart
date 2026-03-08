import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/navbar.dart';

class UpdateStudent extends StatefulWidget {

  final String id;
  final Map<String, dynamic> student;

  const UpdateStudent({super.key, required this.id, required this.student});

  @override
  State<UpdateStudent> createState() => _UpdateStudentState();
}

class _UpdateStudentState extends State<UpdateStudent> {

  final nameController = TextEditingController();
  final idController = TextEditingController();
  final emailController = TextEditingController();
  final courseController = TextEditingController();
  final ageController = TextEditingController();

  @override
  void initState() {
    super.initState();

    nameController.text = widget.student['name'];
    idController.text = widget.student['studentId'];
    emailController.text = widget.student['email'];
    courseController.text = widget.student['course'];
    ageController.text = widget.student['age'];
  }

  Future<void> updateStudent() async {

    await FirebaseFirestore.instance
        .collection("students")
        .doc(widget.id)
        .update({

      "name": nameController.text,
      "studentId": idController.text,
      "email": emailController.text,
      "course": courseController.text,
      "age": ageController.text
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Student Updated Successfully"))
    );

    Navigator.pop(context);
  }

  Widget buildField(String label, TextEditingController controller){

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: TextField(
        controller: controller,

        decoration: InputDecoration(
          labelText: label,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Update Student")),

      bottomNavigationBar: const BottomNav(currentIndex: 2),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: SingleChildScrollView(

          child: Column(
            children: [

              buildField("Name", nameController),
              buildField("Student ID", idController),
              buildField("Email", emailController),
              buildField("Degree", courseController),
              buildField("Age", ageController),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: updateStudent,

                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(15),
                  ),

                  child: const Text(
                    "Update Student",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}