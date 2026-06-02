import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_database/ui/firebase_animated_list.dart';
import 'package:flutter/material.dart';
import '../Authentications/Utils/utils.dart';
import 'Add_notes.dart';
import 'ShowFull_Notes.dart';

class Notes_Homescreen extends StatefulWidget {
  const Notes_Homescreen({super.key});

  @override
  State<Notes_Homescreen> createState() => _Notes_HomescreenState();
}

class _Notes_HomescreenState extends State<Notes_Homescreen> {
  final searchFilter = TextEditingController();
  final updateController = TextEditingController();

  final auth = FirebaseAuth.instance;
  final ref = FirebaseDatabase.instance.ref('Notes');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title:  Center(child: Text("Notes",style: TextStyle(fontWeight: FontWeight.bold),)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TextFormField(
              controller: searchFilter,
              decoration:InputDecoration(
                  hintText: "Search",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  )
              ),
              onChanged: (String value){
                setState(() {

                });

              },
            ),
          ),
          SizedBox(height: 20,),
          Expanded(
            child: FirebaseAnimatedList(

                query: ref,
                itemBuilder:(context, snapshot,animation, index){
                  final title =( snapshot.child('title').value.toString());

                  if(searchFilter.text.isEmpty){

                    return
                      Card(

                          color: Color(0xF5B4E2FB),
                          margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),

                          ),
                          child:
                          ListTile(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => ShowFull_Notes(

                                  title: snapshot.child('note').value.toString(),
                                  note: snapshot.child('note').value.toString(),
                                  id: snapshot.child('id').value.toString()

                              ),));
                            },
                            title: Text(snapshot.child('note').value.toString(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontWeight: FontWeight.w500),),
                            subtitle:
                            Text("ID:${snapshot.child('id').value.toString()}",style: TextStyle(
                                fontSize: 12, color: Colors.grey),),
                            trailing:
                            PopupMenuButton(
                                icon: Icon(Icons.more_vert),
                                itemBuilder: (context) => [

                                  PopupMenuItem(
                                      value : 1,
                                      child: ListTile(
                                          onTap: (){
                                            Navigator.pop(context);
                                            ref.child(snapshot.child('id').value.toString()).remove();
                                          },
                                          leading: Icon(Icons.delete),
                                          title: Text("Delete")

                                      ))
                                ]) ,
                          )
                      );


                  }else if(title.toLowerCase().toLowerCase().contains(searchFilter.text.toLowerCase().toLowerCase())){
                    return ListTile(
                        subtitle: Text(snapshot.child('id').value.toString()),
                        title: Text(snapshot.child('title').value.toString())
                    );
                  }else {
                    return Container();

                  }

                } ),
          ),

        ],
      ),
      floatingActionButton:
      FloatingActionButton.extended(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(
            builder: (context) => AddPost(),
          ),
          );
        },

        icon: const Icon(Icons.add, color: Colors.white,),

        label: const Text("Add Notes",
          style: TextStyle(color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Future<void>  showMyDialog(String title , String id)async{
    updateController.text = title;
    return showDialog(
        context : context,
        builder : (BuildContext  context) {
          return AlertDialog(
            title: Text("Update"),
            content:  Container(
              child: TextField(
                controller: updateController,
              ),
            ),
            actions: [
              TextButton(onPressed: (){
                Navigator.pop(context);
              }, child: Text("Cancel")),
              TextButton(onPressed: (){
                ref.child(id).update({
                  'title': updateController.text.toLowerCase()
                }).then((value){
                  Utils().toastMassage('Post Update');
                }).onError((error, stacTrace){
                  Utils().toastMassage(error.toString());
                });
                Navigator.pop(context);
              }, child: Text("Update")),
            ],
          );

        }
    );
  }
}