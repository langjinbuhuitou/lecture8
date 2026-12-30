import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart_model.dart';

/// 所有 AppBar 共用的购物车角标，通过 watch 实时刷新总件数。
class CartBadgeAction extends StatelessWidget {
  const CartBadgeAction({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final totalItems = context.watch<CartModel>().totalItems;

    return IconButton(
      tooltip: '购物车，共 $totalItems 件',
      onPressed: onPressed,
      icon: Badge.count(
        count: totalItems,
        isLabelVisible: totalItems > 0,
        child: const Icon(Icons.shopping_cart_outlined),
      ),
    );
  }
}
