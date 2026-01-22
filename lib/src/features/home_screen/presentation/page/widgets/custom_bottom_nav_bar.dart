import 'package:flutter/material.dart';
import 'package:rick_and_morty_explorer/app_colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _NavItem(
              icon: Icons.style_rounded,
              isActive: true,
            ),
            _NavItem(
              icon: Icons.favorite_border_rounded,
              isActive: false,
            ),
            _NavItem(
              icon: Icons.chat_bubble_outline_rounded,
              isActive: false,
            ),
            _NavItem(
              icon: Icons.person_outline_rounded,
              isActive: false,
            ),
            _NavItem(
              icon: Icons.more_horiz,
              isActive: false,
            ),
          ],
        ),
      ),
    );
  }
}


class _NavItem extends StatelessWidget {
  final IconData icon;
  final bool isActive;

  const _NavItem({
    required this.icon,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 44,
      decoration: isActive
          ? BoxDecoration(
              color: AppColors.purple900,
              borderRadius: BorderRadius.circular(12),
            )
          : null,
      child: Icon(
        icon,
        color: isActive ? AppColors.primary : AppColors.textSecondary,
        size: 28,
      ),
    );
  }
}