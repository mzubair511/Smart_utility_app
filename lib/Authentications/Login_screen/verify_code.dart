import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../dashboard_screen.dart';
import '../Round_button/Round_button.dart';
import '../Utils/utils.dart';

class verify_code extends StatefulWidget {
  final  String verificationId;
  const verify_code({super.key, required this.verificationId});

  @override
  State<verify_code> createState() => _verify_codeState();
}

class _verify_codeState extends State<verify_code> {
  bool loading = false;
  final VerifyCodeControler = TextEditingController();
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
              controller:  VerifyCodeControler,
              decoration: InputDecoration(
                  hintText: "6 Digit Code"
              ),
            ),
            SizedBox(height: 30,),
            RoundButton(title: "Verify", loading :loading, onTap: () async{
              setState(() {
                loading = true;
              });

              final credential = PhoneAuthProvider.credential(
                  verificationId: widget.verificationId,
                  smsCode: VerifyCodeControler.text.toString()

              );
              try {
                await auth.signInWithCredential(credential);
                Navigator.push(context, MaterialPageRoute(builder:  (context) => Homescreen(),));
                setState(() {
                  loading = false;
                });

              }catch(e){
                setState(() {
                  loading = false;
                });
                Utils().toastMassage(e.toString());
              }



            })

          ],
        ),
      ),
    );
  }
}