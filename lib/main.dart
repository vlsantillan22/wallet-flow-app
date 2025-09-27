import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_wallet_app/wallet/domain/usecase/wallet_use_case.dart';
import 'package:flutter_wallet_app/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:flutter_wallet_app/wallet/presentation/page/wallet_page.dart';
import 'package:flutter_wallet_app/wallet/wallet_injection.dart';
import 'package:get_it/get_it.dart';

void main() {
  initWalletInjections();

  final sl = GetIt.instance;
  runApp(
    BlocProvider(
      create: (_) => WalletCubit(sl<WalletUseCase>()),
      child: const MaterialApp(home: WalletPage()),
    ),
  );
}
