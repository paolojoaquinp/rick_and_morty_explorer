import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:rick_and_morty_explorer/app_colors.dart';
import 'package:rick_and_morty_explorer/models/profile_model.dart';
import 'package:rick_and_morty_explorer/src/core/context_extension.dart';

class CardCharacterWidget extends StatelessWidget {
  final ProfileModel profile;

  const CardCharacterWidget({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width * .7,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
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
            // Profile Image
            CachedNetworkImage(
              imageUrl: profile.imageUrl,
              fit: BoxFit.fitHeight,
              placeholder: (context, url) => Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    color: Color(0xff1A1A1A),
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
                      color: Colors.white.withOpacity(.1),
                    ),
                  ),
                ],
              ),
              errorWidget: (context, url, error) => const Icon(Icons.error),
            ),
            // Image.network(
            //   profile.imageUrl,
            //   fit: BoxFit.cover,
            // ),
            // Gradient Overlay
            Container(
              decoration: BoxDecoration(
                gradient: AppColors.cardOverlayGradient,
              ),
            ),
            // Top Left - Options Button
            Positioned(
              top: 16,
              left: 16,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.more_horiz,
                  color: AppColors.primary,
                  size: 24,
                ),
              ),
            ),
            // Top Right - Send Button
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.send_rounded,
                  color: AppColors.white,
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
                  // Name and Age
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          profile.name,
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: AppColors.white,
                          ),
                          maxLines: 2,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '${profile.age}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Location
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: AppColors.white),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${profile.location} • ${profile.distance}',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.white.withValues(alpha: 0.9),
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
                      children: profile.tags
                          .map((tag) => _buildTag(tag))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Slide Indicators (placeholder for future)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildIndicator(false),
                      const SizedBox(width: 8),
                      _buildIndicator(true), // Active
                      const SizedBox(width: 8),
                      _buildIndicator(false),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildIndicator(bool isActive) {
    return Container(
      width: isActive ? 32 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.white
            : AppColors.white.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
