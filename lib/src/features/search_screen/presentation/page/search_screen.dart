import 'package:flutter/material.dart';
import 'package:rick_and_morty_explorer/src/core/design/tokens/tokens.dart';

/// Placeholder screen for character search functionality.
/// 
/// This screen will be implemented with search features for finding
/// Rick and Morty characters.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Palette.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 24),
              // Search Header
              Text(
                'Search Characters',
                style: AppTextStyle.headlineMedium,
              ),
              const SizedBox(height: 24),
              // Search Input (placeholder)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Palette.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Palette.border,
                    width: 1,
                  ),
                ),
                child: TextField(
                  style: AppTextStyle.bodyLarge,
                  decoration: InputDecoration(
                    hintText: 'Search by name...',
                    hintStyle: AppTextStyle.bodyLarge.copyWith(
                      color: Palette.textTertiary,
                    ),
                    border: InputBorder.none,
                    icon: Icon(
                      Icons.search_rounded,
                      color: Palette.textSecondary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 48),
              // Empty state
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search_rounded,
                        size: 80,
                        color: Palette.textTertiary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Search for characters',
                        style: AppTextStyle.bodyLarge.copyWith(
                          color: Palette.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Find your favorite Rick and Morty characters',
                        style: AppTextStyle.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 120), // Space for bottom nav
            ],
          ),
        ),
      ),
    );
  }
}
