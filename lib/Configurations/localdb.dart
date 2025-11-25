import 'package:krushit_avdev_shopping_app/CustomWidgets/cart_product.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  static final DbHelper instance = DbHelper._internal();
  DbHelper._internal();

  Database? _db;

  Future<void> init() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'mini_ecom.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, v) async {
        // cart table
        await db.execute('''
        CREATE TABLE cart(
          productId INTEGER PRIMARY KEY,
          title TEXT,
          price REAL,
          thumbnail TEXT,
          quantity INTEGER
        )
      ''');
      },
    );
  }

  Future<List<CartProducts>> getCartProductss() async {
    final db = _db!;
    final rows = await db.query('cart');
    return rows.map((r) => CartProducts.fromMap(r)).toList();
  }

  Future<void> upsertCartProducts(CartProducts item) async {
    final db = _db!;
    await db.insert(
      'cart',
      item.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeCartProducts(int productId) async {
    final db = _db!;
    await db.delete('cart', where: 'productId = ?', whereArgs: [productId]);
  }

  Future<void> clearCart() async {
    final db = _db!;
    await db.delete('cart');
  }
}
