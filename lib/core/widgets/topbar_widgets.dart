import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// A reusable button for starting a live broadcast session.
///
/// Use anywhere a prominent call-to-action is needed to start the live stream.
class StartLiveButton extends StatelessWidget {
  const StartLiveButton({
    super.key,
    this.label = 'Démarrer Diffusion Live',
  });

  /// The text label displayed on the button.
  final String label;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        context.go('/diffusionlive');
      },
      icon: const Icon(Icons.podcasts_outlined),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFEF4444),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 2,
        shadowColor: const Color(0xFFEF4444).withValues(alpha: 0.25),
      ),
    );
  }
}

/// A small profile chip showing the current user's avatar, name and role.
class UserProfileChip extends StatelessWidget {
  const UserProfileChip({
    super.key,
    this.name = 'Jean Dupont',
    this.role = 'Admin',
    this.avatarUrl = 'https://i.pravatar.cc/100?img=12',
    this.onTap,
  });

  /// Display name of the user.
  final String name;

  /// Role/Subtitle of the user.
  final String role;

  /// Avatar image URL.
  final String avatarUrl;

  /// Optional callback when the chip is tapped.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFE5E7EB)),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 12,
                backgroundImage: NetworkImage(avatarUrl),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    role,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 6),
              const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
