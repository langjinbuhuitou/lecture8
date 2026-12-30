import 'package:flutter_test/flutter_test.dart';
import 'package:lecture8/models/cart_model.dart';

void main() {
  group('CartModel', () {
    test('初始数量和总价为零', () {
      final model = CartModel();

      expect(model.availableProducts, hasLength(4));
      expect(model.totalItems, 0);
      expect(model.totalPrice, 0);
      expect(model.quantityOf('notebook'), 0);
    });

    test('加购和减购会更新数量、总价并通知监听者', () {
      final model = CartModel();
      var notificationCount = 0;
      model.addListener(() => notificationCount++);

      model.addProduct('notebook');
      model.addProduct('notebook');
      model.addProduct('pen');

      expect(model.quantityOf('notebook'), 2);
      expect(model.totalItems, 3);
      expect(model.totalPriceInCents, 2910);
      expect(notificationCount, 3);

      model.removeOneProduct('notebook');
      expect(model.quantityOf('notebook'), 1);
      expect(model.totalItems, 2);
      expect(model.totalPriceInCents, 1630);
      expect(notificationCount, 4);

      model.removeOneProduct('notebook');
      model.removeOneProduct('pen');
      expect(model.totalItems, 0);
      expect(model.totalPriceInCents, 0);
      expect(notificationCount, 6);
    });

    test('零数量商品继续减购不会改变状态或发送通知', () {
      final model = CartModel();
      var notificationCount = 0;
      model.addListener(() => notificationCount++);

      model.removeOneProduct('pen');

      expect(model.quantityOf('pen'), 0);
      expect(model.totalItems, 0);
      expect(notificationCount, 0);
    });

    test('双击对应的收藏操作可以来回切换', () {
      final model = CartModel();

      model.toggleFavorite('cup');
      expect(model.isFavorite('cup'), isTrue);

      model.toggleFavorite('cup');
      expect(model.isFavorite('cup'), isFalse);
    });

    test('长按删除会移除商品并同步清理数量、总价和收藏', () {
      final model = CartModel();
      model.addProduct('folder');
      model.addProduct('folder');
      model.addProduct('pen');
      model.toggleFavorite('folder');

      model.deleteProduct('folder');

      expect(model.availableProducts, hasLength(3));
      expect(model.isDeleted('folder'), isTrue);
      expect(model.quantityOf('folder'), 0);
      expect(model.isFavorite('folder'), isFalse);
      expect(model.totalItems, 1);
      expect(model.totalPriceInCents, 350);
    });
  });
}
