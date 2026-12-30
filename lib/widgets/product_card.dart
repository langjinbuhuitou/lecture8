import 'package:flutter/material.dart';

import '../models/product.dart';

/// 商品卡只负责展示和转交手势事件，具体状态由 CartModel 管理。
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.quantity,
    required this.isFavorite,
    required this.onAdd,
    required this.onRemove,
    required this.onToggleFavorite,
    required this.onDelete,
  });

  final Product product;
  final int quantity;
  final bool isFavorite;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final VoidCallback onToggleFavorite;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Flutter 手势竞技场会分别识别双击和长按，两者不会同时触发。
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onDoubleTap: onToggleFavorite,
      onLongPress: onDelete,
      child: Card(
        margin: EdgeInsets.zero,
        color: isFavorite ? colorScheme.secondaryContainer : null,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: colorScheme.primaryContainer,
                    child: Icon(product.icon),
                  ),
                  const Spacer(),
                  Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? colorScheme.error : null,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                product.name,
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                '¥${product.price.toStringAsFixed(2)} / 件',
                style: TextStyle(color: colorScheme.primary),
              ),
              const SizedBox(height: 4),
              Text(
                isFavorite ? '已收藏 · 双击可取消' : '双击收藏 · 长按删除',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton.filledTonal(
                    tooltip: '减少一件',
                    onPressed: quantity > 0 ? onRemove : null,
                    icon: const Icon(Icons.remove),
                  ),
                  Text(
                    '$quantity',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  IconButton.filled(
                    tooltip: '加入购物车',
                    onPressed: onAdd,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
