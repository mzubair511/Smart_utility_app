import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../Login_screen/login_screen.dart';
import '../Round_button/Round_button.dart';
import '../Utils/utils.dart';
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey   = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  FirebaseAuth _auth = FirebaseAuth.instance;
  bool loading = false;

  void signup(){
    setState(() {
      loading= true;
    });
    _auth.createUserWithEmailAndPassword(
        email: emailController.text.toString(),
        password: passwordController.text.toString()
    ).then((value) {
      setState(() {
        loading= false;
      });
    },).onError( (error, stackTrace) {
      setState(() {
        loading = false;
      });
      Utils().toastMassage(error.toString());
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
                  border: Border.all(color: Color(0xFF030E29),width: 3),
                ),

                width: MediaQuery.of(context).size.width,
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment:CrossAxisAlignment.center,

                    children: [

                      Text('SignUp',style: TextStyle(fontSize: 30),),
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
                              SizedBox(height: 15,),
                              TextFormField(
                                controller:  passwordController,
                                decoration: InputDecoration(
                                    hintText:  'Confirm Password',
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
                        title: 'Sign Up',
                        loading: loading,
                        onTap: (){
                          if(_formKey.currentState!.validate() ){
                            signup();
                          }
                        },
                      ),
                      SizedBox(height: 30,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Already have account?'),
                          TextButton(onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
                          }, child: Text('Login'))

                        ],
                      ),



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