# 课堂作业8：form_cart（表单校验与跨页购物车）

- 课程：移动应用开发
- 学号：20251060075　姓名：林金豪
- 对应实践指南：第8课（第10周）交互与状态管理

## 一、运行方式

```bash
flutter pub get
flutter run -d windows          # 开发调试
flutter build windows --release # 生成 exe
```

生成的可执行文件在 `build/windows/x64/runner/Release/lecture8.exe`。

## 二、完成的要求

1. 登录页表单校验
   - 学号：必填、长度必须是 10 位、只能是数字（三条规则分开写，错误提示分别为“学号不能为空”“学号必须为10位”“学号只能包含数字”）。
   - 密码：必填、长度不少于 6 位（提示“密码不能为空”“密码长度至少为6位”）。
   - 使用 `Form` + `GlobalKey<FormState>` + `TextFormField`，开启自动校验；校验不通过时登录按钮禁用，通过后走命名路由 `/cart` 并把学号传过去。
2. 状态提升改造
   - 商品页放了一个“父组件共享计数”的小例子：父 State 持有计数，子按钮通过回调上报修改，兄弟 Text 同步显示，界面上直接标注了这是状态提升。
3. Provider 共享购物车
   - `CartModel extends ChangeNotifier` 管理数量、收藏、删除和合计，顶层用 `ChangeNotifierProvider` 提供。
   - 界面读数据用 `context.watch`，点击事件用 `context.read`；所有页面的 AppBar 角标都实时显示总件数。
   - 另外做了一个独立的购物车汇总页，从汇总页加购后返回商品页，数量与角标同步，验证跨页共享。
4. 手势交互
   - 双击商品卡：收藏 / 取消收藏（`onDoubleTap`）。
   - 长按商品卡：删除并弹出 SnackBar 提示（`onLongPress`），与双击不冲突。

## 三、目录结构

```
lib/
  main.dart                     # 入口，注册 Provider 与命名路由
  models/product.dart           # 商品模型
  models/cart_model.dart        # 购物车状态（ChangeNotifier）
  pages/login_page.dart         # 登录页（表单校验）
  pages/cart_page.dart          # 商品页（状态提升示例 + 手势）
  pages/cart_summary_page.dart  # 购物车汇总页
  utils/login_validators.dart   # 三条校验规则
  widgets/cart_badge_action.dart# AppBar 角标
  widgets/product_card.dart     # 商品卡（双击收藏、长按删除）
test/
  utils/login_validators_test.dart
  models/cart_model_test.dart
```

## 四、运行截图

校验未通过时不能提交：

![登录校验](docs/screenshots/08-01-form-validation.png)

状态提升、Provider 跨页合计、双击收藏和长按删除：

![购物车与手势](docs/screenshots/08-02-cart-provider-gestures.png)

截图都是完整屏幕截图，包含任务栏和右下角系统时间。

## 五、验证结果

- `flutter analyze`：No issues found
- `flutter test`：11 项通过（校验规则 6 项、CartModel 5 项）
- 手工验证：错误输入无法登录；父计数 +1；主列表加购 2 件、汇总页加购 1 件、另一件加购 1 件后合计 4 件 41.90 元；双击收藏生效；长按第三件后列表剩 3 件并出现删除提示。

## 六、AI 使用说明

使用了 TraeCode AI 辅助搭建工程骨架、编写表单校验、Provider 状态管理和手势交互代码，并辅助生成测试用例。AI 给出的代码都实际运行验证过：`flutter analyze`、`flutter test` 以及上面的手工操作截图都是本机真实结果。
