import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../dashboard_screen.dart';
import '../Round_button/Round_button.dart';
import '../SignUp_Screen/SignUp_Screen.dart';
import '../Utils/utils.dart';
import 'loginWith_phone.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<LoginScreen> {
  final _formKey   = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  FirebaseAuth _auth = FirebaseAuth.instance;
  bool loading = false;
  void login(){
    setState(() {
      loading = true;
    });
    _auth.signInWithEmailAndPassword(
        email: emailController.text.toString(),
        password: passwordController.text.toString()).then((value){
      Utils().toastMassage(value.user!.email.toString());
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Homescreen(),));
      setState(() {
        loading = false;
      });

    }).onError((error, stackTrace) {
      debugPrint(error.toString());
      Utils().toastMassage(error.toString());
      setState(() {
        loading= false;
      });

    },);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
  @override

  Widget build(BuildContext context) {
    return
      Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
        ),
        body:
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Center(
              child: Container(
                margin: EdgeInsets.only(top: 60),
                decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Color(0xFF030E29),width: 3)
                ),

                width: MediaQuery.of(context).size.width,
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment:CrossAxisAlignment.center,

                    children: [

                      Text('Login',style: TextStyle(fontSize: 30),),
                      SizedBox(height: 50,),
                      Form(
                          key:  _formKey,
                          child:
                          Column(
                            children: [
                              TextFormField(
                                controller:  emailController,
                                decoration: InputDecoration(
                                    hintText:  'Email',
                                    prefixIcon: Icon(Icons.account_circle_rounded)
                                ),
                                validator: (value){
                                  if(value!.isEmpty){
                                    return 'Enter email';
                                  }

                                  return null;
                                },

                              ),
                              SizedBox(height: 15,),
                              TextFormField(
                                controller:  passwordController,
                                decoration: InputDecoration(
                                    hintText:  'Password',
                                    prefixIcon: Icon(Icons.lock)
                                ),
                                validator: (value) {
                                  if (value!.isEmpty){
                                    return 'Enter password';
                                  }
                                  return null;
                                },

                              ),
                              SizedBox(height: 25),

                            ],
                          )),

                      RoundButton(

                        title: 'Login',
                        loading: loading,

                        onTap: (){
                          if(_formKey.currentState!.validate() ){
                            login();

                          }
                        },
                      ),
                      SizedBox(height: 30,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Dont have account?'),
                          TextButton(onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => SignUpScreen()));
                          }, child: Text('Sign Up'))

                        ],
                      ),
                      SizedBox(height: 25,),
                      InkWell(
                        onTap: (){
                          Navigator.push(context,MaterialPageRoute(builder: (context) =>LoginwithPhonenumber() ,));
                        },
                        child: Container(
                          height: 30,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: Colors.black12
                              ),
                              borderRadius: BorderRadius.circular(50)


                          ),
                          child: Center(
                            child: Text("Login with Phone"),
                          ),
                        ),
                      )

                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
  }
}