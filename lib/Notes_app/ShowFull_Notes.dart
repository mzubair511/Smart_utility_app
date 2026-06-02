import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class ShowFull_Notes extends StatefulWidget {
  final String id;
  final String title;
  final String note;

  const ShowFull_Notes({
    super.key,
    required this.id,
    required this.title,
    required this.note,
  });

  @override
  State<ShowFull_Notes> createState() => _ShowFull_NotesState();
}

class _ShowFull_NotesState extends State<ShowFull_Notes> {
  final TextEditingController updateController = TextEditingController();

  final DatabaseReference ref =
  FirebaseDatabase.instance.ref('Notes');

  @override
  void dispose() {
    updateController.dispose();
    super.dispose();
  }

  void updateNote() async {
    final snapshot = await ref.child(widget.id).get();

    updateController.text =
        snapshot.child('note').value.toString();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Update Note'),

          content: TextField(
            controller: updateController,
            maxLines: null,
            decoration: InputDecoration(
              hintText: "Enter updated note",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),

            TextButton(
              onPressed: () async {
                await ref.child(widget.id).update({
                  'note': updateController.text,
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Note Updated"),
                  ),
                );
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 40),
          child: const Text("Note Detail", style: TextStyle(fontWeight: FontWeight.bold)),
        ),

        actions: [
          IconButton(
            onPressed: updateNote,
            icon: const Icon(Icons.edit),
          ),
        ],
      ),

      body: StreamBuilder(
        stream: ref.child(widget.id).onValue,

        builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text("Something went wrong"),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.snapshot.value == null) {
            return const Center(
              child: Text("No Data Found"),
            );
          }

          Map data = snapshot.data!.snapshot.value as Map;

          return Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  data['title'] ?? '',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.grey.shade200,
                  ),

                  child: Text(
                    data['note'] ?? '',
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}