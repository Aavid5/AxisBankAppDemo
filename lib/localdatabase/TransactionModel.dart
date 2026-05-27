class TransactionModel {
  final int? id;
  final String date;
  final String month;
  final String desc;
  final String amount;
  final bool credit;

  TransactionModel({
    this.id,
    required this.date,
    required this.month,
    required this.desc,
    required this.amount,
    required this.credit,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'month': month,
      'desc': desc,
      'amount': amount,
      'credit': credit ? 1 : 0,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'],
      date: map['date'],
      month: map['month'],
      desc: map['desc'],
      amount: map['amount'],
      credit: map['credit'] == 1,
    );
  }
}
