import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CharacterAvatar extends StatelessWidget {
  final String imageUrl;
  final String status;
  final String? heroTag;

  const CharacterAvatar({
    super.key,
    required this.imageUrl,
    required this.status,
    this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 180,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _getAvatarBackgroundColor(status),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: heroTag != null
            ? Hero(
                tag: heroTag!,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    90,
                  ), // Circular for 180x180
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    width: 164,
                    height: 164,
                  ),
                ),
              )
            : ClipRRect(
                borderRadius: BorderRadius.circular(90), // Circular for 180x180
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  width: 164,
                  height: 164,
                ),
              ),
      ),
    );
  }

  Color _getAvatarBackgroundColor(String status) {
    switch (status.toLowerCase()) {
      case 'alive':
        return const Color(0xFF81C784);
      case 'dead':
        return const Color(0xFFEF9A9A);
      default:
        return const Color(0xFFBDBDBD);
    }
  }
}
