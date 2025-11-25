import 'package:flutter/material.dart';
import 'package:krushit_avdev_shopping_app/CustomWidgets/items.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ItemCard extends StatelessWidget {
  final Items item;
  const ItemCard({required this.item, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: CachedNetworkImage(
                imageUrl: item.thumbnail_image,
                fit: BoxFit.cover,
                width: MediaQuery.of(context).size.width * 0.2,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(9.0),
            child: Text(
              textAlign: TextAlign.center,
              item.item_name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              '\$${item.item_price.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
