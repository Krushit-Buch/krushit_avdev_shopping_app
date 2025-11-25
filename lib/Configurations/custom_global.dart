import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:krushit_avdev_shopping_app/Configurations/apis.dart';
import 'package:krushit_avdev_shopping_app/Configurations/product_info.dart';

import 'package:krushit_avdev_shopping_app/CustomWidgets/cart_product.dart';
import 'package:krushit_avdev_shopping_app/Configurations/localdb.dart';

import 'package:krushit_avdev_shopping_app/CustomWidgets/items.dart';

final apiServiceProvider = Provider((ref) => ApiService());

final product_infoProvider = Provider(
  (ref) => product_info(ref.read(apiServiceProvider)),
);

final productListProvider =
    StateNotifierProvider<CustomGlobal_Product, ProductListState>(
      (ref) => CustomGlobal_Product(ref.read(product_infoProvider)),
    );

final cartProvider =
    StateNotifierProvider<CustomGlobal_Cart, List<CartProducts>>(
      (ref) => CustomGlobal_Cart(),
    );

class CustomGlobal_Cart extends StateNotifier<List<CartProducts>> {
  CustomGlobal_Cart() : super([]) {
    _loadFromDb();
  }

  Future<void> _loadFromDb() async {
    final items = await DbHelper.instance.getCartProductss();
    state = items;
  }

  Future<void> addToCart(CartProducts item) async {
    final existingIndex = state.indexWhere((c) => c.itemId == item.itemId);
    if (existingIndex >= 0) {
      state[existingIndex].item_quantity += item.item_quantity;
      state = [...state];
      await DbHelper.instance.upsertCartProducts(state[existingIndex]);
    } else {
      state = [...state, item];
      await DbHelper.instance.upsertCartProducts(item);
    }
  }

  Future<void> updateQuantity(int productId, int quantity) async {
    final index = state.indexWhere((c) => c.itemId == productId);
    if (index < 0) return;
    state[index].item_quantity = quantity;
    state = [...state];
    await DbHelper.instance.upsertCartProducts(state[index]);
  }

  Future<void> remove(int productId) async {
    state = state.where((c) => c.itemId != productId).toList();
    await DbHelper.instance.removeCartProducts(productId);
  }

  double total() {
    return state.fold(0.0, (s, item) {
      debugPrint("item : ${item}");
      return s + item.item_price * item.item_quantity;
    });
  }

  Future<void> clear() async {
    state = [];
    await DbHelper.instance.clearCart();
  }
}

class ProductListState {
  final bool isLoading;
  final String? error;
  final List<Items> products;
  final bool hasMore;
  final int page;

  ProductListState({
    this.isLoading = false,
    this.error,
    this.products = const [],
    this.hasMore = true,
    this.page = 0,
  });

  ProductListState copyWith({
    bool? isLoading,
    String? error,
    List<Items>? products,
    bool? hasMore,
    int? page,
  }) => ProductListState(
    isLoading: isLoading ?? this.isLoading,
    error: error,
    products: products ?? this.products,
    hasMore: hasMore ?? this.hasMore,
    page: page ?? this.page,
  );
}

class CustomGlobal_Product extends StateNotifier<ProductListState> {
  final product_info info;
  final int pageSize;
  bool _loadingMore = false;

  CustomGlobal_Product(this.info, {this.pageSize = 20})
    : super(ProductListState()) {
    loadFirstPage();
  }

  Future<void> loadFirstPage() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final list = await info.fetchProductsPage(0, pageSize: pageSize);
      state = state.copyWith(
        products: list,
        isLoading: false,
        page: 0,
        hasMore: list.length >= pageSize,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> loadNextPage() async {
    if (_loadingMore || !state.hasMore) return;
    _loadingMore = true;
    final nextPage = state.page + 1;
    try {
      final list = await info.fetchProductsPage(nextPage, pageSize: pageSize);
      final merged = [...state.products, ...list];
      state = state.copyWith(
        products: merged,
        page: nextPage,
        hasMore: list.length >= pageSize,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
    } finally {
      _loadingMore = false;
    }
  }

  Future<void> refresh() async => loadFirstPage();
}
