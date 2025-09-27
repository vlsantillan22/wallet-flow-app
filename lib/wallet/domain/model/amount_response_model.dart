class AmountResponseModel {
  final String message;
  final int balance;

  AmountResponseModel({required this.message, required this.balance});

  factory AmountResponseModel.fromJson(Map<String, dynamic> json) {
    return AmountResponseModel(
      message: json['message'] as String,
      balance: json['balance'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'balance': balance};
  }
}
