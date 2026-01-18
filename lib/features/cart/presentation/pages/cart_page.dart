import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection_container.dart';
import '../cubit/cart_cubit.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CartCubit>()..loadCart(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Shopping Cart')),
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is CartLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CartLoaded) {
              if (state.items.isEmpty) {
                 return const Center(child: Text("Your cart is empty."));
              }
              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.items.length,
                      itemBuilder: (context, index) {
                         final item = state.items[index];
                         return ListTile(
                           leading: Image.network(item.image, width: 50, height: 50, fit: BoxFit.cover),
                           title: Text(item.title),
                           subtitle: Text('\$${item.price} x ${item.quantity}'),
                           trailing: Row(
                             mainAxisSize: MainAxisSize.min,
                             children: [
                               IconButton(
                                 icon: const Icon(Icons.remove),
                                 onPressed: () {
                                   if (item.quantity > 1) {
                                      context.read<CartCubit>().updateQuantity(item.productId, item.quantity - 1);
                                   } else {
                                     context.read<CartCubit>().removeFromCart(item.productId);
                                   }
                                 },
                               ),
                               Text('${item.quantity}'),
                               IconButton(
                                 icon: const Icon(Icons.add),
                                 onPressed: () => context.read<CartCubit>().updateQuantity(item.productId, item.quantity + 1),
                               ),
                               IconButton(
                                 icon: const Icon(Icons.delete, color: Colors.red),
                                 onPressed: () => context.read<CartCubit>().removeFromCart(item.productId),
                               ),
                             ],
                           ),
                         );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Total:', style: Theme.of(context).textTheme.titleLarge),
                            Text('\$${state.totalAmount.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Checkout feature to be implemented')));
                            },
                            child: const Text('Checkout'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            } else if (state is CartError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
