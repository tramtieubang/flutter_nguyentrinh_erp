import 'package:flutter/material.dart';
import 'config/theme.dart';
import 'config/routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,

      // 🚀 App luôn đi qua Splash để check login
      initialRoute: Routes.splash,
      routes: Routes.pages,
    );
  }
}
