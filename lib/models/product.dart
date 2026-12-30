import 'package:flutter/material.dart';

/// 商品使用“分”保存价格，避免浮点累加造成总价误差。
@immutable
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.priceInCents,
    required this.icon,
  });

  final String id;
  final String name;
  final int priceInCents;
  final IconData icon;

  double get price => priceInCents / 100;
}

/// 课堂演示固定使用的四件商品。
const List<Product> demoProducts = [
  Product(
    id: 'notebook',
    name: '笔记本',
    priceInCents: 1280,
    icon: Icons.menu_book_outlined,
  ),
  Product(id: 'pen', name: '中性笔', priceInCents: 350, icon: Icons.edit_outlined),
  Product(
    id: 'folder',
    name: '文件夹',
    priceInCents: 800,
    icon: Icons.folder_outlined,
  ),
  Product(
    id: 'cup',
    name: '保温杯',
    priceInCents: 3990,
    icon: Icons.coffee_outlined,
  ),
];

Product productById(String id) {
  return demoProducts.firstWhere((product) => product.id == id);
}
