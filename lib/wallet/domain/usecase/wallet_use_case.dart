import 'package:flutter_wallet_app/shared/api_response.dart';
import 'package:flutter_wallet_app/wallet/data/wallet_repository.dart';
import 'package:flutter_wallet_app/wallet/domain/model/amount_request_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/amount_response_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/balance_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/debit_request_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/debit_response_model.dart';

class WalletUseCase {
  final WalletRepository _walletRepository;

  WalletUseCase(this._walletRepository);

  Future<ApiResponse<BalanceModel>> getBalance() {
    return _walletRepository.getBalance();
  }

  Future<ApiResponse<AmountResponseModel>> cashIn(
    AmountRequestModel request,
  ) {
    return _walletRepository.cashIn(request);
  }

  Future<ApiResponse<DebitResponseModel>> debit(
    DebitRequestModel request,
  ) {
    return _walletRepository.debit(request);
  }
}
