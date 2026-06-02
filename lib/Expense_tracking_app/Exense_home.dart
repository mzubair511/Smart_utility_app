import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'Add_expense.dart';

class ExpenseHome extends StatefulWidget {
  const ExpenseHome({super.key});

  @override
  State<ExpenseHome> createState() => _ExpenseHomeState();
}

class _ExpenseHomeState extends State<ExpenseHome> {

  double totalExpense = 0;
  double thisMonth = 0;
  double thisYear = 0;

  double food = 0;
  double travel = 0;
  double bills = 0;
  double shopping = 0;
  double others = 0;

  Future<void> deleteExpense(String id) async {

    await FirebaseFirestore.instance
        .collection("expenses")
        .doc(id)
        .delete();
  }


  Future<void> updateExpense(
      String id,
      String title,
      double amount,
      String category,
      ) async {

    await FirebaseFirestore.instance
        .collection("expenses")
        .doc(id)
        .update({

      "title": title,
      "amount": amount,
      "category": category,
    });
  }



  Widget indicator(Color color, String text) {

    return Padding(

      padding: const EdgeInsets.only(bottom: 10),

      child: Row(
        children: [
          Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              color: color, shape: BoxShape.circle,
            ),
          ),

          const SizedBox(width: 8),

          Text(text, style: const TextStyle(fontWeight: FontWeight.w500,),),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      floatingActionButton:
      FloatingActionButton.extended(
        backgroundColor: const Color(0xffee6856),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(
            builder: (context) => AddExpense(),
          ),
          );
        },

        icon: const Icon(Icons.add, color: Colors.white,),

        label: const Text("Add Expense",
          style: TextStyle(color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection("expenses").snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          totalExpense = 0;
          thisMonth = 0;
          thisYear = 0;

          food = 0;
          travel = 0;
          bills = 0;
          shopping = 0;
          others = 0;

          var docs = snapshot.data!.docs;

          for (var doc in docs) {

            double amount = (doc['amount'] as num).toDouble();
            String category = doc['category'];

            DateTime date = (doc['date'] as Timestamp).toDate();
            totalExpense += amount;
            DateTime now = DateTime.now();
            if (date.month == now.month &&
                date.year == now.year) {
              thisMonth += amount;
            }

            if (date.year == now.year) {
              thisYear += amount;
            }
            if (category == "Food") {
              food += amount;
            }
            else if (category == "Travel") {
              travel += amount;
            }
            else if (category == "Bills") {
              bills += amount;
            }
            else if (category == "Shopping") {
              shopping += amount;
            }
            else {
              others += amount;
            }
          }

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(
                top: 50,
                left: 20,
                right: 20,
                bottom: 100,
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  // ================= HEADER =================

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Welcome To"),
                          SizedBox(height: 5),
                          Text(
                            "M Zubair", style: TextStyle(
                            fontSize: 22,
                            fontWeight:
                            FontWeight.bold,
                          ),
                          ),
                        ],
                      ),

                      ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: Image.asset("images/boy1.jpg",
                          height: 80,
                          width: 80,
                          fit: BoxFit.cover,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Manage your\nExpenses",
                    style: TextStyle(fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ================= PIE CHART =================
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Expenses",
                              style: TextStyle(fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "\$${totalExpense.toStringAsFixed(0)}",
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 28,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 20),
                        SizedBox(height: 250,
                          child: Row(
                            children: [
                              Expanded(child: PieChart(
                                PieChartData(
                                  sectionsSpace: 2,
                                  centerSpaceRadius: 40,
                                  sections: [
                                    PieChartSectionData(
                                      value: food == 0 ? 0.1 : food,
                                      color: Colors.red,
                                      title:
                                      totalExpense == 0
                                          ? "0%"
                                          : "${((food / totalExpense) * 100).toStringAsFixed(1)}%",
                                      radius: 55,
                                      titleStyle:
                                      const TextStyle(
                                        color: Colors.white,
                                        fontWeight:
                                        FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),

                                    PieChartSectionData(
                                      value: travel == 0 ? 0.1 : travel,
                                      color: Colors.blue,
                                      title: totalExpense == 0
                                          ? "0%"
                                          : "${((travel / totalExpense) * 100).toStringAsFixed(1)}%",
                                      radius: 55,
                                      titleStyle:
                                      const TextStyle(color: Colors.white,
                                        fontWeight: FontWeight.bold, fontSize: 12,
                                      ),
                                    ),

                                    PieChartSectionData(
                                      value: bills == 0 ? 0.1 : bills, color: Colors.green,

                                      title: totalExpense == 0 ? "0%"
                                          : "${((bills / totalExpense) * 100).toStringAsFixed(1)}%",

                                      radius: 55,
                                      titleStyle: const TextStyle(color: Colors.white,
                                        fontWeight: FontWeight.bold, fontSize: 12,
                                      ),
                                    ),

                                    PieChartSectionData(
                                      value: shopping == 0 ? 0.1 : shopping,
                                      color: Colors.orange,
                                      title: totalExpense == 0 ? "0%"
                                          : "${((shopping / totalExpense) * 100).toStringAsFixed(1)}%",
                                      radius: 55,
                                      titleStyle: const TextStyle(color: Colors.white,
                                        fontWeight: FontWeight.bold, fontSize: 12,
                                      ),
                                    ),

                                    PieChartSectionData(
                                      value: others == 0 ? 0.1 : others, color: Colors.purple,
                                      title: totalExpense == 0 ? "0%"
                                          : "${((others / totalExpense) * 100).toStringAsFixed(1)}%",

                                      radius: 55,
                                      titleStyle: const TextStyle(color: Colors.white,
                                        fontWeight: FontWeight.bold, fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ),

                              const SizedBox(width: 15),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  indicator(Colors.red, "Food"),
                                  indicator(Colors.blue, "Travel"),
                                  indicator(Colors.green, "Bills"),
                                  indicator(Colors.orange, "Shopping"),
                                  indicator(Colors.purple, "Others"),
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ================= MONTH / YEAR =================

                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(15),
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("This Month"),
                              const SizedBox(height: 10),

                              Text("\$${thisMonth.toStringAsFixed(0)}",
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight:
                                  FontWeight.bold,
                                  color: Colors.green,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width: 15),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.red.shade100,
                            borderRadius: BorderRadius.circular(15),
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("This Year"),
                              const SizedBox(height: 10),
                              Text("\$${thisYear.toStringAsFixed(0)}",
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight:
                                  FontWeight.bold,
                                  color: Colors.red,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // ================= ALL EXPENSES =================

                  const Text(
                    "All Expenses",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  ListView.builder(
                    shrinkWrap: true,
                    physics:
                    const NeverScrollableScrollPhysics(),
                    itemCount: docs.length,
                    itemBuilder: (context, index) {
                      var data = docs[index];
                      return Card(
                        color: Color(0xffca9590),
                        margin: const EdgeInsets.only(bottom: 15),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.orange.shade100,
                            child: const Icon(Icons.money,
                              color: Colors.black,
                            ),
                          ),

                          title: Text(data['title']),

                          subtitle:
                          Text(data['category']),

                          trailing: Row(

                            mainAxisSize:
                            MainAxisSize.min,

                            children: [

                              Text(

                                "\$${data['amount']}",

                                style: const TextStyle(
                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),

                              // ================= EDIT =================

                              IconButton(

                                onPressed: () {

                                  TextEditingController
                                  titleController =
                                  TextEditingController(
                                    text: data['title'],
                                  );

                                  TextEditingController
                                  amountController =
                                  TextEditingController(
                                    text:
                                    "${data['amount']}",
                                  );

                                  showDialog(

                                    context: context,

                                    builder: (context) {

                                      return AlertDialog(

                                        title: const Text(
                                            "Edit Expense"),

                                        content: Column(

                                          mainAxisSize:
                                          MainAxisSize.min,

                                          children: [

                                            TextField(

                                              controller:
                                              titleController,

                                              decoration:
                                              const InputDecoration(
                                                hintText:
                                                "Title",
                                              ),
                                            ),

                                            const SizedBox(
                                                height: 10),

                                            TextField(

                                              controller:
                                              amountController,

                                              keyboardType:
                                              TextInputType.number,

                                              decoration:
                                              const InputDecoration(
                                                hintText:
                                                "Amount",
                                              ),
                                            ),
                                          ],
                                        ),

                                        actions: [

                                          TextButton(
                                            onPressed: () {Navigator.pop(context);},

                                            child: const Text("Cancel"),),

                                          ElevatedButton(
                                            onPressed: () async {await updateExpense(
                                              data.id,
                                              titleController.text,
                                              double.parse(amountController.text,),
                                              data['category'],
                                            );
                                            Navigator.pop(context);
                                            },

                                            child: const Text(
                                                "Update"),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },

                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.blue,
                                ),
                              ),

                              // ================= DELETE =================

                              IconButton(

                                onPressed: () async {

                                  await deleteExpense(
                                      data.id);
                                },

                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
