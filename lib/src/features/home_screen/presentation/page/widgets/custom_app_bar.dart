import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_explorer/src/core/design/tokens/tokens.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/presentation/bloc/characters_bloc.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  // Gender filters for Rick and Morty API
  static const List<Map<String, String?>> _genderFilters = [
    {'label': 'All', 'value': null},
    {'label': '👩‍🦰 Female', 'value': 'female'},
    {'label': '🙎‍♂️ Male', 'value': 'male'},
    {'label': '👽 Genderless', 'value': 'genderless'},
    {'label': 'Unknown', 'value': 'unknown'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header with title
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rick And Morty Explorer',
                  style: AppTextStyle.headlineLarge.copyWith(
                    color: Palette.textPrimary,
                    fontSize: 24,
                  ),
                ),
                Text(
                  'Explore and find your favorite character',
                  style: AppTextStyle.bodySmall.copyWith(
                    color: Palette.textPrimary,
                  ),
                ),
              ],
            ),
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Palette.surface,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(
                  color: Palette.border,
                  width: 1,
                ),
              ),
              child: Icon(
                Icons.settings,
                color: Palette.textSecondary,
                size: 22,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Gender Filter Chips
        BlocBuilder<CharactersBloc, CharactersState>(
          buildWhen: (previous, current) {
            // Only rebuild when gender filter changes
            final previousGender = previous is CharactersDataLoadedState 
                ? previous.currentGender 
                : null;
            final currentGender = current is CharactersDataLoadedState 
                ? current.currentGender 
                : null;
            return previousGender != currentGender;
          },
          builder: (context, state) {
            final selectedGender = state is CharactersDataLoadedState 
                ? state.currentGender 
                : null;
            
            return SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _genderFilters.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = _genderFilters[index];
                  final isSelected = selectedGender == filter['value'];
                  
                  return _CategoryChip(
                    label: filter['label']!,
                    isSelected: isSelected,
                    onTap: () {
                      context.read<CharactersBloc>().add(
                        CharactersFilterByGenderEvent(gender: filter['value']),
                      );
                    },
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  const _CategoryChip({
    required this.label,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Palette.primary : Palette.surface,
          borderRadius: BorderRadius.circular(AppRadius.full),
          border: Border.all(
            color: isSelected ? Palette.primary : Palette.border,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyle.labelLarge.copyWith(
            color: isSelected ? Palette.textOnPrimary : Palette.textSecondary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}