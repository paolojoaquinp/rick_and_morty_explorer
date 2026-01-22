import 'package:flutter/material.dart';
import 'package:rick_and_morty_explorer/src/core/design/tokens/palette.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // User Avatar
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Palette.primary, width: 2),
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/images/avatar_julia.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 12),
        // User Info
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Julia K, 25',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Palette.textPrimary,
                      letterSpacing: -0.32,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.verified,
                    size: 18,
                    color: Palette.primary,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: 14,
                    color: Palette.primary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Florence, Italy',
                    style: TextStyle(
                      fontSize: 13,
                      color: Palette.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // Notification Bell
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Palette.purple50,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.notifications_rounded,
            color: Palette.primary,
            size: 24,
          ),
        ),
      ],
    );
  }
}