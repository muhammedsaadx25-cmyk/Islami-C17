import 'package:flutter/material.dart';
import 'package:islami/config/theme/theme_manager.dart';
import 'package:islami/core/routes_manager/routes_manager.dart';

void main() {
  runApp(Islami());
}

class Islami extends StatelessWidget {
  const Islami({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeManager.light,
      debugShowCheckedModeBanner: false,
      routes: RoutesManager.routes,
      initialRoute: RoutesManager.mainLayout,
    );
  }
}
