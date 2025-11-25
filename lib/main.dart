import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:krushit_avdev_shopping_app/Pages/ProductScreens/MasterProductScreen.dart';
import 'package:krushit_avdev_shopping_app/Configurations/localdb.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DbHelper.instance.init(); // KB: Initalazing the local db
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AV Devs Mini E-Commerce',
      theme: ThemeData(primarySwatch: Colors.lightBlue),
      home: const MasterProductListScreen(),
    );
  }
}
