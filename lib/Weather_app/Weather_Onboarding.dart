import 'package:flutter/material.dart';



import 'Weather_home.dart';



class weather_Onboarding extends StatefulWidget {
  const weather_Onboarding({super.key});

  @override
  State<weather_Onboarding> createState() => _weather_OnboardingState();
}

class _weather_OnboardingState extends State<weather_Onboarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0x778FC5FF),

      body: Column(
        children: [

          const SizedBox(height: 150),

          Image.asset('images/weather_onboarding.png',

            fit: BoxFit.cover,),

          const SizedBox(height: 100.0),

          Expanded(
            child: Container(

              margin: const EdgeInsets.only(
                left: 15.0,
                right: 15.0,
                bottom: 20.0,
              ),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                color: Colors.white,
              ),

              width: MediaQuery.of(context).size.width,

              child: Column(
                children: [

                  const SizedBox(height: 30),

                  Text(
                    "Weather App",
                    textAlign: TextAlign.center,
                    style:
                    TextStyle(
                        fontSize: 40,
                        color:  Color(0x7702589C),
                        fontWeight: FontWeight.bold
                    ),

                  ),

                  const SizedBox(height: 40),

                  const Padding(
                    padding:
                    EdgeInsets.only(left: 30, right: 30),

                    child: Text(
                      "Stay ahead of the weather in your city and "
                          "plan your day with confidence.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),

                  GestureDetector(

                    onTap: () {

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                          const Weather_Screen(),
                        ),
                      );

                    },

                    child: Container(

                      margin: const EdgeInsets.only(
                        left: 40.0,
                        right: 40.0,
                      ),

                      child: Material(

                        elevation: 3.0,

                        borderRadius:
                        BorderRadius.circular(60),

                        child: Container(

                          height: 60,

                          decoration: BoxDecoration(
                            color: const Color(0x77033C60),

                            borderRadius:
                            BorderRadius.circular(60),
                          ),

                          width:
                          MediaQuery.of(context).size.width,

                          child: const Center(
                            child: Text(
                              "Get Started",

                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

