import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// A filled social button that copies the provided link for sharing.
class SocialButton extends StatelessWidget {
  const SocialButton({
    required this.color,
    required this.icon,
    required this.label,
    this.link,
    super.key,
  });

  final Color color;
  final IconData icon;
  final String label;
  final String? link;

  @override
  Widget build(BuildContext context) {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    return SizedBox(
      height: 44,
      child: ElevatedButton.icon(
        onPressed: () async {
          final shareLink = link ?? '';
          if (shareLink.isNotEmpty) {
            await Clipboard.setData(ClipboardData(text: shareLink));
            scaffoldMessenger.showSnackBar(
              SnackBar(
                content: Text('Lien copié pour $label'),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        icon: Icon(icon),
        label: Text(label),
      ),
    );
  }
}
