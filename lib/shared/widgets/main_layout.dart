import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import 'bilimly_app_bar.dart';
import 'bottom_navigation.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const BilimlyAppBar(),
      body: child,
      bottomNavigationBar: const BilimlyBottomNavigation(),
    );
  }
}

