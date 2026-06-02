import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';


import '../Authentications/Utils/utils.dart';
import 'Notifcation/Todo_notification.dart';



class Todo_Homescreen extends StatefulWidget {
  const Todo_Homescreen({super.key});

  @override
  State<Todo_Homescreen> createState() => _Todo_HomescreenState();
}

class _Todo_HomescreenState extends State<Todo_Homescreen> {
  final searchFilter = TextEditingController();
  final updateController = TextEditingController();

  final auth = FirebaseAuth.instance;
  final userId = FirebaseAuth.instance.currentUser!.uid;

  late final DatabaseReference ref =
  FirebaseDatabase.instance.ref('todo/$userId');

  TimeOfDay? selectedTime;

  void showAddTodoDialog() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add Todo",style: TextStyle(fontWeight: FontWeight.bold),),
          content: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              TextField(
                controller: controller,
                decoration: InputDecoration(hintText: "Enter task"),
              ),
              SizedBox(height: 15,),
              ElevatedButton(
                onPressed: picTime,
                child: Text(selectedTime == null ?"Pick Time":selectedTime!.format(context),
                ),)
            ],
          ),

          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                if (controller.text.isEmpty) return;

                final time = selectedTime ?? TimeOfDay.now();

                String id = DateTime.now().millisecondsSinceEpoch.toString();

                DateTime scheduledTime = getDateTime(time);
                if (scheduledTime.isBefore(DateTime.now())) {
                  scheduledTime = scheduledTime.add(Duration(days: 1));
                }

                await ref.child(id).set({
                  'id': id,
                  'title': controller.text,
                  'isDone': false,
                  'time': time.format(context)
                });

                await NotificationServices().scheduleNotification(
                  id.hashCode,
                  controller.text,
                  scheduledTime,
                );

                controller.clear();
                selectedTime = null;

                Navigator.pop(context);

                Utils().toastMassage("Todo Added");
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }
  Future<void>picTime()async{
    final TimeOfDay? picked =await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now());
    if(picked != null){
      setState(() {
        selectedTime = picked;

      });
    }
  }
  DateTime getDateTime(TimeOfDay time){
    final now = DateTime.now();
    return DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 55),
          child: Text("My Todo", style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextFormField(
              controller: searchFilter,
              decoration: InputDecoration(
                hintText: "Search",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onChanged: (value) => setState(() {}),
            ),
          ),

          Text("InCompleted",style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
          Expanded(
            child: FirebaseAnimatedList(
              query: ref,
              itemBuilder: (context, snapshot, animation, index) {
                final title =
                    snapshot.child('title').value?.toString() ?? '';
                final id =
                    snapshot.child('id').value?.toString() ?? '';
                final isDone =
                    snapshot.child('isDone').value as bool? ?? false;


                if (searchFilter.text.isNotEmpty &&
                    !title
                        .toLowerCase()
                        .contains(searchFilter.text.toLowerCase())) {
                  return SizedBox();
                }


                if (isDone) return SizedBox();

                return SizeTransition(
                  sizeFactor: animation,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Card(
                      color: Color(0xffe3cbea),
                      child: ListTile(
                        title:Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(title),
                            SizedBox(height: 4,),
                            Text(snapshot.child('time').value.toString(),
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            )
                          ],
                        ),


                        leading: Checkbox(
                          value: isDone,
                          onChanged: (value) {
                            ref.child(id).update({'isDone': value});
                          },
                        ),


                        trailing: PopupMenuButton(
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              child: ListTile(
                                onTap: () {
                                  Navigator.pop(context);
                                  showMyDialog(title, id);
                                },
                                leading: Icon(Icons.edit),
                                title: Text("Edit"),
                              ),
                            ),
                            PopupMenuItem(
                              child: ListTile(
                                onTap: () {
                                  Navigator.pop(context);
                                  ref.child(id).remove();
                                },
                                leading: Icon(Icons.delete),
                                title: Text("Delete"),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Divider(thickness: 4,),

          Text("Completed",style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
          Expanded(
            child: FirebaseAnimatedList(
              query: ref,
              itemBuilder: (context, snapshot, animation, index) {
                final title =
                    snapshot.child('title').value?.toString() ?? '';
                final id =
                    snapshot.child('id').value?.toString() ?? '';
                final isDone =
                    snapshot.child('isDone').value as bool? ?? false;

                if (!isDone) return SizedBox();

                return SizeTransition(
                  sizeFactor: animation,
                  child: ListTile(
                    title: Text(
                      title,
                      style: TextStyle(
                          decoration: TextDecoration.lineThrough),
                    ),

                    leading: Checkbox(
                      value: isDone,
                      onChanged: (value) {
                        ref.child(id).update({'isDone': value});
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: showAddTodoDialog,
        child: Icon(Icons.add),

      ),
    );
  }


  Future<void> showMyDialog(String title, String id) async {
    updateController.text = title;

    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Update"),
          content: TextField(
            controller: updateController,
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Cancel")),
            TextButton(
              onPressed: () {
                ref.child(id).update({
                  'title': updateController.text,
                });

                Navigator.pop(context);
              },
              child: Text("Update"),
            ),
          ],
        );
      },
    );
  }
}
