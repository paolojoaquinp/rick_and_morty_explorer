import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:rick_and_morty_explorer/src/core/design/tokens/palette.dart';

/// A custom floating bottom navigation bar with glassmorphism effect.
/// 
/// This widget displays a pill-shaped navigation bar at the bottom of the screen
/// with animated indicator that moves between tabs.
class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 24,
      left: 0,
      right: 0,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildBackground(
            child: Container(
              height: 62,
              width: 200, // Adjusted for 2 tabs
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      // Animated Indicator
                      AnimatedAlign(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOutCubic,
                        alignment: _getAlignment(currentIndex),
                        child: Container(
                          width: constraints.maxWidth / 2,
                          height: 54,
                          decoration: BoxDecoration(
                            color: Palette.primary.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(70),
                          ),
                        ),
                      ),
                      // Buttons
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildNavButton(
                            constraints,
                            Icons.home_rounded,
                            'Home',
                            0,
                          ),
                          _buildNavButton(
                            constraints,
                            Icons.search_rounded,
                            'Search',
                            1,
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(70),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: Palette.surface.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(70),
            border: Border.all(
              color: Palette.primary.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }

  Alignment _getAlignment(int index) {
    switch (index) {
      case 0:
        return const Alignment(-1.0, 0.0);
      case 1:
        return const Alignment(1.0, 0.0);
      default:
        return const Alignment(-1.0, 0.0);
    }
  }

  Widget _buildNavButton(
    BoxConstraints constraints,
    IconData icon,
    String label,
    int index,
  ) {
    final bool isActive = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: constraints.maxWidth / 2,
        height: 62,
        color: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive
                  ? Palette.accent
                  : Palette.textSecondary,
              size: 24,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: isActive 
                    ? Palette.textPrimary 
                    : Palette.textSecondary,
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
