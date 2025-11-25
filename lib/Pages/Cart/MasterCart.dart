import 'package:flutter/material.dart';
import 'package:krushit_avdev_shopping_app/Pages/Cart/Viewcart.dart';

class MasterCartScreen extends StatelessWidget {
  const MasterCartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Cart',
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
      ),
      body: SafeArea(child: ViewCartScreen()),
    );
  }
}
