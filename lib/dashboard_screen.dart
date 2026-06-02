import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:smart_utility_app/main.dart';
import 'Authentications/Login_screen/login_screen.dart';
import 'Expense_tracking_app/expense_Onboarding.dart';
import 'Notes_app/Notes_Home.dart';
import 'Todo_app/todo_home.dart';
import 'Weather_app/Weather_Onboarding.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {

    final auth = FirebaseAuth.instance;

    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF020617)
          : const Color(0xFFF8FAFC),

      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,

        backgroundColor:
        isDark
            ? const Color(0xFF020617)
            : const Color(0xFFF8FAFC),

        centerTitle: true,

        title: Text("Home",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color:
            isDark
                ? Colors.white
                : Colors.black,
          ),
        ),

        actions: [
          PopupMenuButton(
            icon: Icon(
              Icons.more_vert,
              color:
              isDark
                  ? Colors.white
                  : Colors.black,
            ),

            itemBuilder: (context) => [
              PopupMenuItem(
                child: ListTile(
                  onTap: () {
                    if (themeNotifier.value ==
                        ThemeMode.light) {
                      themeNotifier.value =
                          ThemeMode.dark;
                    } else {
                      themeNotifier.value =
                          ThemeMode.light;
                    }
                    Navigator.pop(context);
                  },

                  leading: const Icon(Icons.dark_mode),
                  title: const Text("Dark Mode"),
                ),
              ),

              PopupMenuItem(
                child: ListTile(
                  onTap: () async {
                    await auth.signOut();
                    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(
                      builder: (context) =>
                          LoginScreen(),
                    ),
                          (route) => false,
                    );
                  },

                  leading: const Icon(Icons.logout),
                  title: const Text('Logout'),
                ),
              ),
            ],
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                borderRadius:
                BorderRadius.circular(25),
                gradient: const LinearGradient(
                  colors: [
                    Colors.blue,
                    Colors.purple,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color:
                    Colors.purpleAccent.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Welcome To",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 8),
                        Text(
                          "Smart Utility App",
                          style: TextStyle(
                            fontSize: 15,

                            color:
                            Colors.white.withOpacity(0.9),
                          ),
                        ),

                      ],
                    ),
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset("images/dashboard.png",
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 15,bottom: 20),
                child: Container(

                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: isDark
                        ? Colors.white.withOpacity(0.05)
                        : Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: isDark
                            ? Colors.black26
                            : Colors.grey.shade300,
                        blurRadius: 10,

                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    children: [
                      buildCard(
                        context,
                        "To-Do",
                        Icons.check_circle,
                        Colors.cyan, () {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (context) => Todo_Homescreen(),),
                        );
                      },
                      ),
                      buildCard(context, "Notes", Icons.note_alt, Colors.purple, () {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (context) => Notes_Homescreen(),
                        ),
                        );
                      },
                      ),
                      buildCard(context, "Expenses",
                        Icons.account_balance_wallet,
                        Colors.orange, () {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) => Onboarding(),
                          ),
                          );
                        },
                      ),

                      buildCard(context, "Weather", Icons.cloud, Colors.blue, () {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (context) => weather_Onboarding(),
                        ),
                        );
                      },
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),
            Center(
              child: Text(
                "Manage everything in one place",
                style: TextStyle(
                  fontSize: 14,
                  color:
                  isDark
                      ? Colors.white54
                      : Colors.black45,
                ),
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget buildCard(
      BuildContext context,
      String title,
      IconData icon,
      Color iconColor,
      VoidCallback onTap,
      ) {

    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return InkWell(

      onTap: onTap,

      borderRadius: BorderRadius.circular(25),

      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius:
          BorderRadius.circular(25),
          color: isDark
              ? Colors.white.withOpacity(0.08)
              : Colors.white,
          border: Border.all(
            color: isDark
                ? Colors.white12
                : Colors.black12,
          ),

          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black54
                  : Colors.grey.shade300,

              blurRadius: 10,
              offset: const Offset(3, 3),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: iconColor.withOpacity(0.15),
              ),
              child: Icon(icon, size: 32,
                color: iconColor,
              ),
            ),

            const Spacer(),

            Text(title, style: TextStyle(fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? Colors.white
                  : Colors.black,
            ),
            ),
          ],
        ),
      ),
    );
  }
}