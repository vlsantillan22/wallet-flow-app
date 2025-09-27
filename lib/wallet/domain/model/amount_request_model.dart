class AmountRequestModel {
  final int amount;

  AmountRequestModel({required this.amount});

  factory AmountRequestModel.fromJson(Map<String, dynamic> json) {
    return AmountRequestModel(amount: json['amount'] as int);
  }

  Map<String, dynamic> toJson() {
    return {'amount': amount};
  }
}
