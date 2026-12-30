import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart_model.dart';
import '../models/product.dart';
import '../widgets/cart_badge_action.dart';
import '../widgets/product_card.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key, required this.studentId});

  final String studentId;

  void _openSummary(BuildContext context) {
    Navigator.pushNamed(context, '/summary', arguments: studentId);
  }

  void _deleteProduct(BuildContext context, Product product) {
    context.read<CartModel>().deleteProduct(product.id);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('已删除“${product.name}”，数量与总价已同步更新'),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  Widget _buildProductGrid(BuildContext context, CartModel cart) {
    final products = cart.availableProducts;

    if (products.isEmpty) {
      return const SizedBox(height: 150, child: Center(child: Text('商品已全部删除')));
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth >= 850
            ? 4
            : constraints.maxWidth >= 520
            ? 2
            : 1;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 220,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(
              product: product,
              quantity: cart.quantityOf(product.id),
              isFavorite: cart.isFavorite(product.id),
              // 界面读取使用 watch，按钮和手势事件统一使用 read。
              onAdd: () => context.read<CartModel>().addProduct(product.id),
              onRemove: () =>
                  context.read<CartModel>().removeOneProduct(product.id),
              onToggleFavorite: () =>
                  context.read<CartModel>().toggleFavorite(product.id),
              onDelete: () => _deleteProduct(context, product),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // 当前页面监听共享模型，任何页面修改后都会重建相关界面。
    final cart = context.watch<CartModel>();
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('课堂作业8 · 商品购物车'),
        actions: [
          CartBadgeAction(onPressed: () => _openSummary(context)),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '你好，学号 $studentId',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
                Chip(
                  avatar: const Icon(Icons.sync, size: 18),
                  label: Text('共享 ${cart.totalItems} 件商品'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text('操作：点击 + / − 调整数量；双击商品卡收藏或取消收藏；长按商品卡删除并显示提示。'),
            const SizedBox(height: 12),
            const StateLiftDemo(),
            const SizedBox(height: 12),
            Text(
              '商品列表（${cart.availableProducts.length} 件）',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            _buildProductGrid(context, cart),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '跨页共享合计：${cart.totalItems} 件　¥${cart.totalPrice.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: () => _openSummary(context),
                    icon: const Icon(Icons.receipt_long_outlined),
                    label: const Text('查看购物车汇总'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 父 State 持有计数，子按钮只通过回调请求父组件修改。
class StateLiftDemo extends StatefulWidget {
  const StateLiftDemo({super.key});

  @override
  State<StateLiftDemo> createState() => _StateLiftDemoState();
}

class _StateLiftDemoState extends State<StateLiftDemo> {
  int _count = 0;

  void _increment() {
    setState(() => _count++);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '状态提升示例（父 State → 子按钮回调 → 兄弟 Text）',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                CounterIncrementButton(onIncrement: _increment),
                const SizedBox(width: 20),
                Expanded(
                  child: Text(
                    '兄弟 Text：父 State 当前计数为 $_count',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CounterIncrementButton extends StatelessWidget {
  const CounterIncrementButton({super.key, required this.onIncrement});

  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonalIcon(
      onPressed: onIncrement,
      icon: const Icon(Icons.add),
      label: const Text('子按钮：让父计数 +1'),
    );
  }
}
