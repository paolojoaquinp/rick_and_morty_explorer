import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:rick_and_morty_explorer/src/core/design/tokens/palette.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/character_model.dart';
import 'package:rick_and_morty_explorer/src/core/context_extension.dart';

class CardCharacterWidget extends StatelessWidget {
  final CharacterModel character;
  final VoidCallback? onTap;

  const CardCharacterWidget({
    super.key,
    required this.character,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: context.width * .7,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Palette.primary.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Character Image
              CachedNetworkImage(
                imageUrl: character.image,
                fit: BoxFit.fitHeight,
                placeholder: (context, url) => Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      color: const Color(0xff1A1A1A),
                      child: SizedBox(
                        width: context.width,
                        child: Image.asset(
                          'assets/images/rick-and-morty-logo.png',
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    ),
                    BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                      child: Container(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                ),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              ),
              // Gradient Overlay
              Container(
                decoration: BoxDecoration(
                  gradient: Palette.cardOverlayGradient,
                ),
              ),
              // Top Left - Status Indicator
              Positioned(
                top: 16,
                left: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(character.status),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    character.status,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Palette.white,
                    ),
                  ),
                ),
              ),
              // Top Right - Gender Icon
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Palette.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _getGenderIcon(character.gender),
                    color: Palette.white,
                    size: 20,
                  ),
                ),
              ),
              // Bottom Content
              Positioned(
                left: 16,
                right: 16,
                bottom: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name
                    Text(
                      character.name,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Palette.white,
                      ),
                      maxLines: 2,
                    ),
                    const SizedBox(height: 8),
                    // Location
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 16, color: Palette.white),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            character.location.name,
                            style: TextStyle(
                              fontSize: 14,
                              color: Palette.white.withValues(alpha: 0.9),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Tags
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildTag('#${character.species}'),
                          _buildTag('#${character.gender}'),
                          if (character.type.isNotEmpty) _buildTag('#${character.type}'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Episode Count Indicator
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.movie_outlined, size: 14, color: Palette.white.withValues(alpha: 0.7)),
                        const SizedBox(width: 4),
                        Text(
                          '${character.episode.length} episodes',
                          style: TextStyle(
                            fontSize: 12,
                            color: Palette.white.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'alive':
        return const Color(0xFF4CAF50);
      case 'dead':
        return const Color(0xFFE57373);
      default:
        return const Color(0xFF9E9E9E);
    }
  }

  IconData _getGenderIcon(String gender) {
    switch (gender.toLowerCase()) {
      case 'male':
        return Icons.male;
      case 'female':
        return Icons.female;
      default:
        return Icons.help_outline;
    }
  }

  Widget _buildTag(String text) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Palette.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: Palette.primary,
        ),
      ),
    );
  }
}
