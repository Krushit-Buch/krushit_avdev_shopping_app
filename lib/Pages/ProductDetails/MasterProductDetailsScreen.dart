import 'package:flutter/material.dart';
import 'package:krushit_avdev_shopping_app/CustomWidgets/counter_badge.dart';
import 'package:krushit_avdev_shopping_app/Pages/ProductDetails/ViewProductDetailsScreen.dart';

class MasterProductDetailsScreen extends StatelessWidget {
  final int productId;
  const MasterProductDetailsScreen({required this.productId, super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Products Details',
          style: TextStyle(
            color: Colors.grey.shade700,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        animateColor: false,
        elevation: 20,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.only(
            bottomLeft: Radius.circular(15),
            bottomRight: Radius.circular(15),
          ),
        ),
        actions: [
          CartButtonWithBadge(),
        ],
      ),
      body: SafeArea(child: ViewProductDetailsScreen(productId: productId)),
    );
  }
}
