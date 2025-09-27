import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_wallet_app/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:flutter_wallet_app/wallet/presentation/state/wallet_state.dart';

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  final _cashInController = TextEditingController();
  final _cashOutController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<WalletCubit>().getBalance();
  }

  @override
  void dispose() {
    _cashInController.dispose();
    _cashOutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Wallet")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocConsumer<WalletCubit, WalletState>(
          listener: (context, state) {
            if (state is WalletError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            String balanceText = "Loading...";

            if (state is WalletLoaded) {
              _cashInController.clear();
              _cashOutController.clear();
              balanceText = "₱${state.data.balance}";
            } else {
              balanceText = "-";
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Current Balance: $balanceText",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),

                TextField(
                  controller: _cashInController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Cash In Amount",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    final amount = int.tryParse(_cashInController.text);
                    if (amount != null) {
                      context.read<WalletCubit>().cashIn(amount);
                    }
                  },
                  child: const Text("Cash In"),
                ),

                const SizedBox(height: 24),

                TextField(
                  controller: _cashOutController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Cash Out Amount",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    final amount = int.tryParse(_cashOutController.text);
                    if (amount != null) {
                      context.read<WalletCubit>().debit(amount);
                    }
                  },
                  child: const Text("Cash Out"),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
