import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:smart_utility_app/Authentications/Login_screen/verify_code.dart';
import '../Round_button/Round_button.dart';
import '../Utils/utils.dart';

class LoginwithPhonenumber extends StatefulWidget {
  const LoginwithPhonenumber({super.key});

  @override
  State<LoginwithPhonenumber> createState() => _LoginwithPhonenumberState();
}

class _LoginwithPhonenumberState extends State<LoginwithPhonenumber> {
  bool loading = false;
  final PhoneNumberControler = TextEditingController();
  final auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 30,),
            TextFormField(
              keyboardType: TextInputType.phone,
              controller:  PhoneNumberControler,
              decoration: InputDecoration(
                  hintText: "+92233456772"
              ),
            ),
            SizedBox(height: 30,),
            RoundButton(title: "Login", loading :loading,
                onTap: (){
                  setState(() {
                    loading= true;
                  });
                  String phone = PhoneNumberControler.text.trim();
                  phone = phone.replaceAll("", "");
                  if(phone.startsWith("03")){
                    phone= "+92"+phone.substring(1);
                  }
                  print("PHONE: $phone");

                  auth.verifyPhoneNumber(
                      phoneNumber: PhoneNumberControler.text,
                      verificationCompleted: (_){
                        setState(() {
                          loading= false;
                        });

                      },
                      verificationFailed: (e){
                        setState(() {
                          loading = false;
                        });
                        Utils().toastMassage(e.toString());
                      },
                      codeSent:  (String verificationId, int? Token) {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => verify_code(verificationId: verificationId,),));
                        setState(() {
                          loading= false;
                        });

                      } ,
                      codeAutoRetrievalTimeout: (e){
                        Utils().toastMassage(e.toString());
                        setState(() {
                          loading= false;
                        });
                      });

                })

          ],
        ),
      ),
    );
  }
}