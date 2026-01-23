import 'package:flutter/material.dart';

class CharacterAvatar extends StatelessWidget {
  final String imageUrl;
  final String status;

  const CharacterAvatar({
    super.key,
    required this.imageUrl,
    required this.status,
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
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: ClipOval(
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                      : null,
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.person,
                size: 80,
                color: Colors.white,
              );
            },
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
