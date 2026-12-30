import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart_model.dart';
import '../widgets/cart_badge_action.dart';

/// 独立汇总页与商品页使用同一个 CartModel，可验证跨页同步。
class CartSummaryPage extends StatelessWidget {
  const CartSummaryPage({super.key, required this.studentId});

  final String studentId;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>();
    final products = cart.availableProducts;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('独立购物车汇总页'),
        actions: const [CartBadgeAction(), SizedBox(width: 8)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '学号 $studentId 的购物车',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text('在此页点击 + 加购，再返回商品页，可验证数量、总价和全局角标实时同步。'),
            const SizedBox(height: 12),
            Expanded(
              child: products.isEmpty
                  ? const Center(child: Text('商品已全部删除，暂无可加购商品'))
                  : ListView.separated(
                      itemCount: products.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final product = products[index];
                        final quantity = cart.quantityOf(product.id);
                        return Card(
                          margin: EdgeInsets.zero,
                          child: ListTile(
                            leading: CircleAvatar(child: Icon(product.icon)),
                            title: Text(product.name),
                            subtitle: Text(
                              '单价 ¥${product.price.toStringAsFixed(2)}　小计 ¥${(product.price * quantity).toStringAsFixed(2)}',
                            ),
                            trailing: SizedBox(
                              width: 150,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  IconButton.filledTonal(
                                    tooltip: '减少一件',
                                    onPressed: quantity > 0
                                        ? () => context
                                              .read<CartModel>()
                                              .removeOneProduct(product.id)
                                        : null,
                                    icon: const Icon(Icons.remove),
                                  ),
                                  Text(
                                    '$quantity',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge,
                                  ),
                                  IconButton.filled(
                                    tooltip: '跨页加购一件',
                                    onPressed: () => context
                                        .read<CartModel>()
                                        .addProduct(product.id),
                                    icon: const Icon(Icons.add),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '共享合计：${cart.totalItems} 件　¥${cart.totalPrice.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  FilledButton.tonalIcon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('返回验证同步'),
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
