import 'package:flutter/material.dart';
import 'package:rick_and_morty_explorer/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class AppShimmer extends StatelessWidget {
  const AppShimmer({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDarkMode ? Theme.of(context).colorScheme.background : AppColors.white,
      highlightColor: !isDarkMode
          ? Theme.of(context).colorScheme.background.withOpacity(.1)
          : AppColors.grey900,
      child: child,
    );
  }
}