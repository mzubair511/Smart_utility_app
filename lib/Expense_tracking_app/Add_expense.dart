import 'package:flutter/material.dart';


import 'Expense_services/firestore_services.dart';
import 'Models/expense_model.dart';

class AddExpense extends StatefulWidget {
  const AddExpense({super.key});

  @override
  State<AddExpense> createState() => _AddExpenseState();
}

class _AddExpenseState extends State<AddExpense> {
  TextEditingController titleController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  String category = "Food";

  List categories = [
    "Food",
    "Travel",
    "Bills",
    "Shopping",
    "Others"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: const Text("Add Expense",style: TextStyle( fontSize: 32,
            fontWeight: FontWeight.bold,
          ),),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset("images/expense.png",
                height: 180,
                width: 180,),
              SizedBox(height: 30,),
              Container(
                decoration: BoxDecoration(
                    border: Border.all(color: Color(0xffee6856),width: 3),
                    borderRadius: BorderRadius.circular(15)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: titleController,
                        decoration: const InputDecoration(
                          labelText: "Expense Title",
                          border: OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 20),

                      TextField(

                        keyboardType: TextInputType.number,
                        controller: amountController,
                        decoration: const InputDecoration(
                          labelText: "Amount",
                          border: OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 20),

                      DropdownButtonFormField(
                        value: category,
                        items: categories.map((e) {
                          return DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            category = value.toString();
                          });
                        },
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 30),

                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xffee6856),
                              foregroundColor: Colors.white
                          ),
                          onPressed: () async {

                            ExpenseModel expense = ExpenseModel(
                              title: titleController.text,
                              category: category,
                              amount: double.parse(amountController.text),
                              date: DateTime.now(),
                            );

                            await FirestoreService().addExpense(expense);

                            Navigator.pop(context);
                          },
                          child: const Text("Add Expense",),
                        ),
                      )
                    ],
                  ),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}