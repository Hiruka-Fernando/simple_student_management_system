import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../widgets/navbar.dart';

class Delete extends StatefulWidget {
  const Delete({super.key});

  @override
  State<Delete> createState() => _DeleteState();
}

class _DeleteState extends State<Delete> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Deleted Students")),

      bottomNavigationBar: const BottomNav(currentIndex: 3),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("deleted_students")
            .snapshots(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          var students = snapshot.data!.docs;

          if (students.isEmpty) {
            return const Center(
              child: Text(
                "No deleted students",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: students.length,

            itemBuilder: (context, index) {

              var data = students[index];

              return Card(

                margin: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),

                elevation: 3,

                child: ListTile(

                  leading: CircleAvatar(
                    backgroundColor: Colors.red,

                    child: Text(
                      data['name'][0],
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),

                  title: Text(
                    data['name'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text("ID: ${data['studentId']}"),
                      Text("Course: ${data['course']}"),
                      Text("Email: ${data['email']}"),
                      Text("Age: ${data['age']}"),

                    ],
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      /// RESTORE STUDENT
                      IconButton(
                        icon: const Icon(Icons.restore, color: Colors.green),

                        onPressed: () async {

                          await FirebaseFirestore.instance
                              .collection("students")
                              .add(data.data() as Map<String, dynamic>);

                          await FirebaseFirestore.instance
                              .collection("deleted_students")
                              .doc(data.id)
                              .delete();

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Student Restored"),
                            ),
                          );
                        },
                      ),

                      /// PERMANENT DELETE
                      IconButton(
                        icon: const Icon(Icons.delete_forever,
                            color: Colors.red),

                        onPressed: () async {

                          await FirebaseFirestore.instance
                              .collection("deleted_students")
                              .doc(data.id)
                              .delete();

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Student Permanently Deleted"),
                            ),
                          );
                        },
                      ),

                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}