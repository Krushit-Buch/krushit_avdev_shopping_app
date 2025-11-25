import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:krushit_avdev_shopping_app/Configurations/custom_global.dart';

class ViewCartScreen extends ConsumerWidget {
  const ViewCartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final notifier = ref.read(cartProvider.notifier);

    debugPrint('cart length = ${cart.length}');
    if (cart.isNotEmpty) {
      debugPrint('first item : ${cart[0]}');
    }

    if (cart.isEmpty) {
      return const Center(child: Text('Cart is empty'));
    }

    return Padding(
      padding: EdgeInsets.only(
        left: MediaQuery.of(context).size.width * 0.03,
        right: MediaQuery.of(context).size.width * 0.03,
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: cart.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, i) {
                final item = cart[i];

                return Card(
                  child: ListTile(
                    leading: Image.network(
                      item.thumbnail_image,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                    ),
                    title: Text(item.item_name),
                    subtitle: Text(
                      '\$${(item.item_price * item.item_quantity).toStringAsFixed(2)}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () {
                            final q = (item.item_quantity - 1).clamp(1, 999);
                            notifier.updateQuantity(item.itemId, q);
                          },
                        ),
                        Text('${item.item_quantity}'),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () => notifier.updateQuantity(
                            item.itemId,
                            item.item_quantity + 1,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => notifier.remove(item.itemId),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          //KB: Total + Checkout
          Container(
            margin: EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey, width: 1),
              // color: Colors.grey.shade500,
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Total: \$${notifier.total().toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Checkout'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  child: const Text('Checkout'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
