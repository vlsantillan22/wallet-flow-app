class DebitRequestModel {
  final int amount;

  DebitRequestModel({required this.amount});

  Map<String, dynamic> toJson() {
    return {'amount': amount};
  }
}
