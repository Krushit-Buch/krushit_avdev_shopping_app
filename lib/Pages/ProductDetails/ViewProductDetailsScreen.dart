import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:krushit_avdev_shopping_app/CustomWidgets/cart_product.dart';
import 'package:krushit_avdev_shopping_app/Configurations/custom_global.dart';

class ViewProductDetailsScreen extends ConsumerWidget {
  final int productId;
  const ViewProductDetailsScreen({required this.productId, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final info = ref.read(product_infoProvider);
    return FutureBuilder(
      future: info.fetchProductById(productId),
      builder: (context, snapshot) {
        //KB: Internet error handling
        if (snapshot.connectionState == ConnectionState.waiting)
          return const Center(child: CircularProgressIndicator());
        if (snapshot.hasError) {
          debugPrint("Error: ${snapshot.error}");
          return Center(child: Text('Please connect to the Internet.'));
        }
        final p = snapshot.data!;
        debugPrint("DATA ${p.item_tags.toString()}");
        return Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              Image.network(
                p.thumbnail_image,
                height: MediaQuery.of(context).size.height * 0.37,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 12),
              Text(p.item_name, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$${p.item_price.toStringAsFixed(2)}', //KB: For decimal value
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  //KB: Ratings
                  RichText(
                    text: TextSpan(
                      children: [
                        WidgetSpan(
                          child: Icon(
                            Icons.star,
                            size: 18,
                            color: Colors.yellow.shade700,
                          ),
                        ),
                        TextSpan(
                          text: ' ${p.item_rating}', //KB: For decimal value
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 7,
                children: List.generate(p.item_tags.length, (itemIndex) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.pink.shade100,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: Colors.black, width: 0.2),
                    ),
                    child: Text(
                      p.item_tags[itemIndex],
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 10),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Brand:\n",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(
                      text: "${p.item_brand}",
                      style: TextStyle(color: Colors.black, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
                label: const Text(
                  'Add to cart',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.blueAccent),
                  elevation: WidgetStatePropertyAll(5),
                ),
                onPressed: () {
                  //KB: Add to cart with quantity = 1
                  ref
                      .read(cartProvider.notifier)
                      .addToCart(
                        CartProducts(
                          itemId: p.item_id,
                          item_name: p.item_name,
                          item_price: p.item_price,
                          thumbnail_image: p.thumbnail_image,
                          item_quantity: 1,
                        ),
                      );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Added to cart'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Description:",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(
                      text: "\n${p.item_description}",
                      style: TextStyle(color: Colors.black, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
