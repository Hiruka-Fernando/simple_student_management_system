import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/navbar.dart';

class Create extends StatefulWidget {
  const Create({super.key});

  @override
  State<Create> createState() => _CreateState();
}

class _CreateState extends State<Create> {

  final nameController = TextEditingController();
  final idController = TextEditingController();
  final emailController = TextEditingController();
  final courseController = TextEditingController();
  final ageController = TextEditingController();

  final students = FirebaseFirestore.instance.collection("students");

  Future<void> addStudent() async {

    await students.add({
      "name": nameController.text,
      "studentId": idController.text,
      "email": emailController.text,
      "course": courseController.text,
      "age": ageController.text
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Student Added Successfully"))
    );

    nameController.clear();
    idController.clear();
    emailController.clear();
    courseController.clear();
    ageController.clear();
  }

  Widget buildField(String label, TextEditingController controller){

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: TextField(
        controller: controller,

        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10)
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Add Student")),

      bottomNavigationBar: const BottomNav(currentIndex: 1),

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
                  onPressed: addStudent,

                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(15)
                  ),

                  child: const Text(
                    "Save Student",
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