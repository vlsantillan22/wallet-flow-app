import 'package:dio/dio.dart';
import 'package:flutter_wallet_app/shared/api_response.dart';
import 'package:flutter_wallet_app/wallet/data/wallet_repository.dart';
import 'package:flutter_wallet_app/wallet/domain/model/amount_request_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/amount_response_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/balance_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/debit_request_model.dart';
import 'package:flutter_wallet_app/wallet/domain/model/debit_response_model.dart';

class WalletRepositoryImpl implements WalletRepository {
  final Dio _dio;

  WalletRepositoryImpl(this._dio);

  @override
  Future<ApiResponse<BalanceModel>> getBalance() async {
    try {
      final response = await _dio.get('/wallet/balance-inquiry');

      final balanceModel = BalanceModel.fromJson(response.data);
      return ApiResponse.success(balanceModel);
    } catch (e) {
      return ApiResponse.failure(e.toString());
    }
  }

  @override
  Future<ApiResponse<AmountResponseModel>> cashIn(
    AmountRequestModel request,
  ) async {
    try {
      final response = await _dio.post(
        '/wallet/cash-in',
        data: request.toJson(),
      );

      final model = AmountResponseModel.fromJson(response.data);
      return ApiResponse.success(model);
    } catch (e) {
      return ApiResponse.failure(e.toString());
    }
  }

  @override
  Future<ApiResponse<DebitResponseModel>> debit(
    DebitRequestModel request,
  ) async {
    try {
      final response = await _dio.post('/wallet/debit', data: request.toJson());

      final model = DebitResponseModel.fromJson(response.data);
      return ApiResponse.success(model);
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data['error'] ?? e.message ?? 'Unknown error';
      return ApiResponse.failure(errorMessage);
    } catch (e) {
      return ApiResponse.failure(e.toString());
    }
  }
}
