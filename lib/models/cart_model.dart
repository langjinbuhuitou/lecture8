import 'package:flutter/foundation.dart';

import 'product.dart';

/// 跨页面共享的购物车状态。
/// 数量、收藏和删除状态都在这里修改，并统一通知监听者刷新。
class CartModel extends ChangeNotifier {
  final Map<String, int> _quantities = {};
  final Set<String> _favoriteProductIds = {};
  final Set<String> _deletedProductIds = {};

  /// 页面只展示未删除的商品。
  List<Product> get availableProducts {
    return demoProducts
        .where((product) => !_deletedProductIds.contains(product.id))
        .toList(growable: false);
  }

  int quantityOf(String productId) => _quantities[productId] ?? 0;

  bool isFavorite(String productId) {
    return _favoriteProductIds.contains(productId);
  }

  bool isDeleted(String productId) {
    return _deletedProductIds.contains(productId);
  }

  int get totalItems {
    return _quantities.values.fold(0, (sum, quantity) => sum + quantity);
  }

  int get totalPriceInCents {
    return _quantities.entries.fold(0, (sum, entry) {
      return sum + productById(entry.key).priceInCents * entry.value;
    });
  }

  double get totalPrice => totalPriceInCents / 100;

  void addProduct(String productId) {
    if (isDeleted(productId)) return;

    _quantities.update(
      productId,
      (quantity) => quantity + 1,
      ifAbsent: () => 1,
    );
    notifyListeners();
  }

  void removeOneProduct(String productId) {
    final quantity = _quantities[productId];
    if (quantity == null) return;

    if (quantity == 1) {
      _quantities.remove(productId);
    } else {
      _quantities[productId] = quantity - 1;
    }
    notifyListeners();
  }

  void toggleFavorite(String productId) {
    if (isDeleted(productId)) return;

    if (!_favoriteProductIds.add(productId)) {
      _favoriteProductIds.remove(productId);
    }
    notifyListeners();
  }

  /// 长按删除商品时，同时清理它的数量和收藏状态。
  void deleteProduct(String productId) {
    if (isDeleted(productId)) return;

    _deletedProductIds.add(productId);
    _quantities.remove(productId);
    _favoriteProductIds.remove(productId);
    notifyListeners();
  }
}
