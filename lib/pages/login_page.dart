import 'package:flutter/material.dart';

import '../utils/login_validators.dart';
import '../widgets/cart_badge_action.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _studentIdController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _canSubmit = false;

  @override
  void dispose() {
    _studentIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool _isFormValid() {
    return validateStudentId(_studentIdController.text) == null &&
        validatePassword(_passwordController.text) == null;
  }

  /// 输入变化时仅更新按钮可用状态；字段错误由 Form 自动校验显示。
  void _refreshSubmitState() {
    final isValid = _isFormValid();
    if (isValid != _canSubmit) {
      setState(() => _canSubmit = isValid);
    }
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      setState(() => _canSubmit = false);
      return;
    }

    Navigator.pushNamed(context, '/cart', arguments: _studentIdController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('课堂作业8 · 登录'),
        actions: const [CartBadgeAction(), SizedBox(width: 8)],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  onChanged: _refreshSubmitState,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        '欢迎使用课堂购物车',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '请填写学号和密码，校验通过后才能进入商品页。',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: _studentIdController,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        validator: validateStudentId,
                        decoration: const InputDecoration(
                          labelText: '学号',
                          hintText: '请输入10位纯数字学号',
                          prefixIcon: Icon(Icons.badge_outlined),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: true,
                        textInputAction: TextInputAction.done,
                        validator: validatePassword,
                        onFieldSubmitted: (_) {
                          if (_canSubmit) _submit();
                        },
                        decoration: const InputDecoration(
                          labelText: '密码',
                          hintText: '至少6位',
                          prefixIcon: Icon(Icons.lock_outline),
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(48),
                        ),
                        onPressed: _canSubmit ? _submit : null,
                        icon: const Icon(Icons.login),
                        label: const Text('登录并进入购物车'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
