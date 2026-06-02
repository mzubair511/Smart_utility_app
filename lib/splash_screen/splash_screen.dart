



import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:smart_utility_app/splash_screen/splash_services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  SplashServices splashScreen = SplashServices();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    splashScreen.islogin(BuildContext, context);

  }
  Widget build(BuildContext context) {

    return Scaffold(
        backgroundColor: Color(0xFF010B1F),
        body:
        SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Image.asset("images/SUA_logo.png",fit: BoxFit.contain,),
        )
      // Center(child: Text("Smart Utility App",style: TextStyle(fontSize: 30),)),
    );

  }
}
