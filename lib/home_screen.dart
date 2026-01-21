import 'package:flutter/material.dart';
import 'app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.neutral0,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 12),
              // Top Header
              const _TopHeader(),
              const SizedBox(height: 16),
              // Profile Card
              const Expanded(child: _ProfileCard()),
              const SizedBox(height: 24),
              // Action Buttons
              const _ActionButtons(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const _BottomNavBar(),
    );
  }
}

// ============================================================================
// Top Header Widget
// ============================================================================
class _TopHeader extends StatelessWidget {
  const _TopHeader();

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
            border: Border.all(color: AppColors.primary300, width: 2),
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
                  const Text(
                    'Julia K, 25',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.labelPrimary,
                      letterSpacing: -0.32,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.verified,
                    size: 18,
                    color: AppColors.primary400,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: 14,
                    color: AppColors.primary400,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Florence, Italy',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.neutral30,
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
            color: AppColors.primary50,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.notifications_rounded,
            color: AppColors.primary400,
            size: 24,
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// Profile Card Widget
// ============================================================================
class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary300.withValues(alpha: 0.3),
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
            // Profile Image (placeholder - single image for now)
            Image.asset(
              'assets/images/profile_ethan.png',
              fit: BoxFit.cover,
            ),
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
                  color: AppColors.neutral0.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.more_horiz,
                  color: AppColors.primary400,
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
                  color: AppColors.primary400,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.send_rounded,
                  color: AppColors.neutral0,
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
                      const Text(
                        'Ethan H.',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppColors.neutral0,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.primary400,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            '23',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.neutral0,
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
                      Icon(
                        Icons.location_on,
                        size: 16,
                        color: AppColors.neutral0,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Florence, Italy  •  8 km away',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.neutral0.withValues(alpha: 0.9),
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
                        _buildTag('#nature'),
                        _buildTag('#books'),
                        _buildTag('#travel'),
                        _buildTag('#movies'),
                        _buildTag('#filmmaking'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Slide Indicators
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
        color: AppColors.neutral0,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.primary500,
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
            ? AppColors.neutral0
            : AppColors.neutral0.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

// ============================================================================
// Action Buttons Widget
// ============================================================================
class _ActionButtons extends StatelessWidget {
  const _ActionButtons();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // X Button (Small)
        _ActionButton(
          size: 56,
          backgroundColor: AppColors.primary100,
          icon: Icons.close_rounded,
          iconColor: AppColors.primary400,
          iconSize: 28,
        ),
        const SizedBox(width: 20),
        // Heart Button (Large)
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primary400,
                AppColors.primary500,
              ],
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary400.withValues(alpha: 0.4),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Icon(
            Icons.favorite_rounded,
            color: AppColors.neutral0,
            size: 36,
          ),
        ),
        const SizedBox(width: 20),
        // Message Button (Small)
        _ActionButton(
          size: 56,
          backgroundColor: AppColors.primary100,
          icon: Icons.chat_bubble_rounded,
          iconColor: AppColors.primary400,
          iconSize: 24,
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final double size;
  final Color backgroundColor;
  final IconData icon;
  final Color iconColor;
  final double iconSize;

  const _ActionButton({
    required this.size,
    required this.backgroundColor,
    required this.icon,
    required this.iconColor,
    required this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: iconColor,
        size: iconSize,
      ),
    );
  }
}

// ============================================================================
// Bottom Navigation Bar Widget
// ============================================================================
class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: AppColors.neutral0,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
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
              color: AppColors.primary100,
              borderRadius: BorderRadius.circular(12),
            )
          : null,
      child: Icon(
        icon,
        color: isActive ? AppColors.primary500 : AppColors.neutral30,
        size: 28,
      ),
    );
  }
}