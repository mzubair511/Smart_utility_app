class ExpenseModel {
  String title;
  String category;
  double amount;
  DateTime date;

  ExpenseModel({
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "category": category,
      "amount": amount,
      "date": date,
    };
  }
}
