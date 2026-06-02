import 'package:cloud_firestore/cloud_firestore.dart';
import '../Models/expense_model.dart';

class FirestoreService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future addExpense(ExpenseModel expenseModel) async {
    await firestore.collection("expenses").add(
      expenseModel.toJson(),
    );
  }
}

