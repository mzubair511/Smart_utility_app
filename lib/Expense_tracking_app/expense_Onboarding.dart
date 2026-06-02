import 'package:flutter/material.dart';
import 'Exense_home.dart';
import 'Expense_services/support_widgets.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6EDC1),

      body: Column(
        children: [

          const SizedBox(height: 100),

          Image.asset('images/onboard.png'),

          const SizedBox(height: 45.0),

          Expanded(
            child: Container(

              margin: const EdgeInsets.only(
                left: 10.0,
                right: 10.0,
                bottom: 20.0,
              ),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(60),
                color: Colors.white,
              ),

              width: MediaQuery.of(context).size.width,

              child: Column(
                children: [

                  const SizedBox(height: 30),

                  Text(
                    "Manage your daily\nlife expenses",
                    textAlign: TextAlign.center,
                    style:
                    AppWidget.headlineTextstyle(30.0),
                  ),

                  const SizedBox(height: 20),

                  const Padding(
                    padding:
                    EdgeInsets.only(left: 30, right: 30),

                    child: Text(
                      "Expense Tracker is a simple and efficient personal finance management app that allows you to track your daily expenses and incomes.",

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 13,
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
                          const ExpenseHome(),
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
                            color: const Color(0xffee6856),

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
