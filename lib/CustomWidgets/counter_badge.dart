import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:krushit_avdev_shopping_app/Configurations/custom_global.dart';
import 'package:krushit_avdev_shopping_app/PAGES/Cart/MasterCart.dart';

class CartButtonWithBadge extends ConsumerWidget {
  const CartButtonWithBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // watch cart - UI updates automatically
    final cart = ref.watch(cartProvider);

    // total quantity (or use cart.length if you want unique items)
    final int count = cart.fold<int>(
      0,
      (sum, item) => sum + item.item_quantity,
    );

    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          icon: const Icon(Icons.shopping_cart),
          onPressed: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const MasterCartScreen()));
          },
        ),

        //KB:count badge
        if (count > 0)
          Positioned(
            right: 4,
            top: 4,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              child: Center(
                child: Text(
                  count > 99 ? '99+' : count.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
