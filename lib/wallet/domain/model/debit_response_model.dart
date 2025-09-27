class DebitResponseModel {
  final String? message;
  final int? balance;
  final String? error;

  DebitResponseModel({this.message, this.balance, this.error});

  factory DebitResponseModel.fromJson(Map<String, dynamic> json) {
    return DebitResponseModel(
      message: json['message'] as String?,
      balance: json['balance'] as int?,
      error: json['error'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'balance': balance,
      'error': error,
    };
  }

  bool get isSuccess => error == null;
}
