import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/cart_model.dart';
import 'pages/cart_page.dart';
import 'pages/cart_summary_page.dart';
import 'pages/login_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Provider 位于 MaterialApp 之上，命名路由切换后仍共享同一购物车。
    return ChangeNotifierProvider(
      create: (_) => CartModel(),
      child: MaterialApp(
        title: '课堂作业8',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const LoginPage(),
          '/cart': (context) {
            final studentId =
                ModalRoute.of(context)!.settings.arguments as String?;
            return CartPage(studentId: studentId ?? '');
          },
          '/summary': (context) {
            final studentId =
                ModalRoute.of(context)!.settings.arguments as String?;
            return CartSummaryPage(studentId: studentId ?? '');
          },
        },
      ),
    );
  }
}
