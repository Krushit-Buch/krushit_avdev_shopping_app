import 'package:flutter/material.dart';
import 'package:krushit_avdev_shopping_app/CustomWidgets/counter_badge.dart';
import 'package:krushit_avdev_shopping_app/Pages/ProductScreens/ViewProductScreen.dart';

class MasterProductListScreen extends StatefulWidget {
  const MasterProductListScreen({super.key});

  @override
  State<MasterProductListScreen> createState() =>
      _MasterProductListScreenState();
}

class _MasterProductListScreenState extends State<MasterProductListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Products',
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
        actions: [CartButtonWithBadge()],
      ),
      body: SafeArea(
        child: ViewProductListScreen(),
      ), // KB: Seperating view and master for maintainibility of the code.
    );
  }
}
