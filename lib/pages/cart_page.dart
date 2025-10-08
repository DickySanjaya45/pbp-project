import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../order/order_cubit.dart';
import '../order/order_state.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Keranjang")),
      body: BlocBuilder<OrderCubit, OrderState>(
        builder: (context, state) {
          if (state is OrderLoaded && state.orders.isNotEmpty) {
            return ListView.builder(
              itemCount: state.orders.length,
              itemBuilder: (context, i) {
                final menu = state.orders[i];
                return ListTile(
                  leading: menu.isAsset
                      ? Image.asset(menu.image, width: 40, height: 40)
                      : Image.network(menu.image, width: 40, height: 40),
                  title: Text(menu.name),
                  subtitle: Text(menu.desc),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(menu.displayPrice),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          context.read<OrderCubit>().removeOrder(menu);
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return const Center(child: Text("Keranjang kosong"));
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            // Tambahkan logika checkout
          },
          child: const Text("Checkout"),
        ),
      ),
    );
  }
}
