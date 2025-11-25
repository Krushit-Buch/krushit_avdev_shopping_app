import 'package:krushit_avdev_shopping_app/CustomWidgets/items.dart';
import 'package:krushit_avdev_shopping_app/Configurations/apis.dart';

class product_info {
  final ApiService api;
  final Map<int, Items> _cacheById = {};
  final Map<int, List<Items>> _pageCache = {}; //KB: page -> products

  product_info(this.api);

  Future<List<Items>> fetchProductsPage(int page, {int pageSize = 20}) async {
    if (_pageCache.containsKey(page)) return _pageCache[page]!;
    final skip = page * pageSize;
    final products = await api.fetchProducts(limit: pageSize, skip: skip);
    _pageCache[page] = products;
    for (var p in products) _cacheById[p.item_id] = p;
    return products;
  }

  Future<Items> fetchProductById(int id) async {
    if (_cacheById.containsKey(id)) return _cacheById[id]!;
    final p = await api.fetchProductById(id);
    _cacheById[id] = p;
    return p;
  }
}
