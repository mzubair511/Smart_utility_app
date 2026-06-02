import 'package:firebase_database/firebase_database.dart';

import 'package:flutter/material.dart';

import '../Authentications/Round_button/Round_button.dart';
import '../Authentications/Utils/utils.dart';
class AddPost extends StatefulWidget {
  const AddPost({super.key});

  @override
  State<AddPost> createState() => _AddPostState();
}

class _AddPostState extends State<AddPost> {
  final PostControler = TextEditingController();
  final titleControler = TextEditingController();
  bool loading = false;
  final databaseRef = FirebaseDatabase.instance.ref("Notes");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 50),
          child: Text("Add post",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 150),
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(width: 2),
                borderRadius: BorderRadius.circular(15),

              ),
              child: Column(
                children: [
                  SizedBox(height: 30,),

                  TextFormField(
                    controller:titleControler,
                    keyboardType:TextInputType.multiline ,
                    maxLines: 1,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText:"Title"

                    ),
                  ),
                  SizedBox(height: 20,),
                  TextFormField(
                    controller:PostControler,
                    keyboardType:TextInputType.multiline ,
                    maxLines: null,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText:"What is in your Mind"

                    ),
                  ),
                  SizedBox(height: 40,),
                  RoundButton(
                      loading: loading,
                      title: "Add",
                      onTap: (){
                        setState(() {
                          loading = true;
                        }

                        );

                        String id = DateTime.now().millisecondsSinceEpoch.toString();
                        databaseRef.child(id).set({
                          'title': titleControler.text.toString(),
                          'note':PostControler.text.toString(),
                          'id': id
                        }).then((value){
                          Utils().toastMassage('Post Add');
                          setState(() {
                            loading = false;
                          });

                        }).onError((error, stackTrace) {
                          Utils().toastMassage(error.toString());
                          setState(() {
                            loading = false;
                          });
                        },);
                      })
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}