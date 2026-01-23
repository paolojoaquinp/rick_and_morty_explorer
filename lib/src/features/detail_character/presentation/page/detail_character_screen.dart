import 'package:flutter/material.dart';
import 'package:rick_and_morty_explorer/src/core/design/tokens/tokens.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/character_model.dart';
import 'package:rick_and_morty_explorer/src/features/detail_character/presentation/page/widgets/character_info_card.dart';
import 'package:rick_and_morty_explorer/src/features/detail_character/presentation/page/widgets/character_avatar.dart';

class DetailCharacterScreen extends StatelessWidget {
  final CharacterModel character;

  const DetailCharacterScreen({
    super.key,
    required this.character,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _getBackgroundColor(character.status),
      body: SafeArea(
        child: Column(
          children: [
            // Top Section with back button and species
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  // Back button and species
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          character.species,
                          textAlign: TextAlign.center,
                          style: AppTextStyle.bodyLarge.copyWith(
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                      ),
                      const SizedBox(width: 40), // Balance the back button
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Character Avatar
                  CharacterAvatar(
                    imageUrl: character.image,
                    status: character.status,
                  ),
                  const SizedBox(height: 16),
                  // Character Name
                  Text(
                    character.name,
                    style: AppTextStyle.headlineLarge.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            // Bottom Section with details
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Palette.background,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Info Cards Row
                      Row(
                        children: [
                          Expanded(
                            child: CharacterInfoCard(
                              label: 'Status',
                              value: character.status,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: CharacterInfoCard(
                              label: 'Gender',
                              value: character.gender,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // About Section
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Palette.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Palette.border,
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'About',
                              style: AppTextStyle.bodySmall.copyWith(
                                color: Palette.textTertiary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _buildAboutText(),
                              style: AppTextStyle.bodyLarge.copyWith(
                                color: Palette.textPrimary,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      // Bottom Action Buttons
                      Row(
                        children: [
                          // Episodes Button
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Palette.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Palette.border,
                                width: 1,
                              ),
                            ),
                            child: Icon(
                              Icons.movie_outlined,
                              color: Palette.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Location Button
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Palette.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Palette.border,
                                width: 1,
                              ),
                            ),
                            child: Icon(
                              Icons.location_on_outlined,
                              color: Palette.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Main Action Button
                          Expanded(
                            child: Container(
                              height: 56,
                              decoration: BoxDecoration(
                                color: Palette.primary,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Center(
                                child: Text(
                                  '${character.episode.length} Episodes',
                                  style: AppTextStyle.labelLarge.copyWith(
                                    color: Palette.textOnPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getBackgroundColor(String status) {
    switch (status.toLowerCase()) {
      case 'alive':
        return const Color(0xFF4CAF50);
      case 'dead':
        return const Color(0xFFE57373);
      default:
        return const Color(0xFF9E9E9E);
    }
  }

  String _buildAboutText() {
    final buffer = StringBuffer();
    buffer.write('${character.name} is a ${character.gender.toLowerCase()} ${character.species.toLowerCase()}');
    
    if (character.type.isNotEmpty) {
      buffer.write(' of type ${character.type}');
    }
    
    buffer.write('. Currently ${character.status.toLowerCase()}');
    
    if (character.location.name.isNotEmpty && character.location.name != 'unknown') {
      buffer.write(' and located at ${character.location.name}');
    }
    
    if (character.origin.name.isNotEmpty && character.origin.name != 'unknown') {
      buffer.write('. Originally from ${character.origin.name}');
    }
    
    buffer.write('.');
    
    return buffer.toString();
  }
}
