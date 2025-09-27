

import 'package:dio/dio.dart';
import 'package:flutter_wallet_app/shared/helper.dart';
import 'package:flutter_wallet_app/wallet/data/wallet_repository.dart';
import 'package:flutter_wallet_app/wallet/data/wallet_repository_impl.dart';
import 'package:flutter_wallet_app/wallet/domain/usecase/wallet_use_case.dart';
import 'package:get_it/get_it.dart';

initWalletInjections() {
  final sl = GetIt.instance;
  Dio appAPI = Dio(Helper.baseOptions("http://127.0.0.1:3000")); // todo IP address of the server here
  sl.registerSingleton<WalletRepository>(WalletRepositoryImpl(appAPI));
  sl.registerSingleton<WalletUseCase>(WalletUseCase(sl()));
}

