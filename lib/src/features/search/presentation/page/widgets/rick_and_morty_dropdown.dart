import 'package:flutter/material.dart';
import 'package:rick_and_morty_explorer/src/core/design/tokens/tokens.dart';

class RickAndMortyDropdown extends StatelessWidget {
  final String? value;
  final String hint;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const RickAndMortyDropdown({
    super.key,
    this.value,
    required this.hint,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Palette.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Palette.border,
          width: 1,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(
            hint,
            style: AppTextStyle.bodyMedium.copyWith(
              color: Palette.textTertiary,
            ),
          ),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Palette.textSecondary,
          ),
          dropdownColor: Palette.surface,
          isExpanded: true,
          style: AppTextStyle.bodyMedium.copyWith(
            color: Palette.textPrimary,
          ),
          items: [
            DropdownMenuItem<String>(
              value: null,
              child: Text(
                'All',
                style: AppTextStyle.bodyMedium.copyWith(
                  color: Palette.textSecondary,
                ),
              ),
            ),
            ...items.map((item) => DropdownMenuItem<String>(
                  value: item.toLowerCase(),
                  child: Text(
                    _capitalize(item),
                    style: AppTextStyle.bodyMedium.copyWith(
                      color: Palette.textPrimary,
                    ),
                  ),
                )),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }
}
