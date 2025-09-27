import 'package:flutter_wallet_app/shared/api_response.dart';
import 'package:flutter_wallet_app/wallet/domain/model/amount_request_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/amount_response_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/balance_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/debit_request_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/debit_response_model.dart';

abstract class WalletRepository {
  Future<ApiResponse<BalanceModel>> getBalance();

  Future<ApiResponse<AmountResponseModel>> cashIn(AmountRequestModel request);

  Future<ApiResponse<DebitResponseModel>> debit(DebitRequestModel request);
}
