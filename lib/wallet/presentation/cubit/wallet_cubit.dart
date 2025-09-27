import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_wallet_app/wallet/domain/model/amount_request_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/debit_request_model.dart';
import 'package:flutter_wallet_app/wallet/domain/usecase/wallet_use_case.dart';
import 'package:flutter_wallet_app/wallet/presentation/state/wallet_state.dart';

class WalletCubit extends Cubit<WalletState> {
  final WalletUseCase _walletUseCase;

  WalletCubit(this._walletUseCase) : super(WalletInitial());

  Future<void> getBalance() async {
    emit(WalletLoading());
    final response = await _walletUseCase.getBalance();
    if (response.success && response.data != null) {
      emit(WalletLoaded(response.data!));
    } else {
      emit(WalletError(response.error ?? 'Unknown error'));
    }
  }

  Future<void> cashIn(int amount) async {
    emit(WalletLoading());
    final request = AmountRequestModel(amount: amount);
    final response = await _walletUseCase.cashIn(request);
    if (response.success && response.data != null) {
      emit(WalletLoaded(response.data!));
    } else {
      emit(WalletError(response.error ?? 'Unknown error'));
    }
  }

  Future<void> debit(int amount) async {
    emit(WalletLoading());
    final request = DebitRequestModel(amount: amount);
    final response = await _walletUseCase.debit(request);
    if (response.success && response.data != null) {
      emit(WalletLoaded(response.data!));
    } else {
      emit(WalletError(response.error ?? 'Unknown error'));
    }
  }
}
