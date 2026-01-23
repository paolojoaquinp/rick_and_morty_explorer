import 'package:flutter/material.dart';
import 'package:rick_and_morty_explorer/src/core/design/tokens/palette.dart';
import 'package:shimmer/shimmer.dart';

class AppShimmer extends StatelessWidget {
  const AppShimmer({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDarkMode ? Theme.of(context).colorScheme.background : Palette.white.withOpacity(0.5),
      highlightColor: !isDarkMode
          ? Theme.of(context).colorScheme.background.withOpacity(.1)
          : Palette.grey900,
      child: child,
    );
  }
}