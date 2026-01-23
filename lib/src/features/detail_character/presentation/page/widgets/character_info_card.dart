import 'package:flutter/material.dart';
import 'package:rick_and_morty_explorer/src/core/design/tokens/tokens.dart';

class CharacterInfoCard extends StatelessWidget {
  final String label;
  final String value;

  const CharacterInfoCard({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Palette.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Palette.border,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyle.bodySmall.copyWith(
              color: Palette.textTertiary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _capitalize(value),
            style: AppTextStyle.headlineSmall.copyWith(
              color: Palette.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }
}
