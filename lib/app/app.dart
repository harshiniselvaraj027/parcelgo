import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import 'router.dart';

class ParcelGoApp extends StatelessWidget {
  const ParcelGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'ParcelGo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: appRouter,
    );
  }
}