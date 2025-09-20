import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

/// AddContentPage
///
/// Subpage used to add new media content (videos, audios, images) to the
/// library. It is displayed when clicking the "Ajouter un contenu" button from
/// the main Contents page.
class AddContentPage extends StatelessWidget {
  const AddContentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top bar with back button and title
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).maybePop(),
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 16),
                label: const Text('Retour'),
              ),
              const Gap(12),
              const Text(
                'Ajouter un contenu',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
          const Divider(height: 32),
          const Text(
            'Médiathèque',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Gap(8),
          const Text(
            'Ajoutez de nouveaux fichiers à votre collection.',
            style: TextStyle(color: Color(0xFF6B7280)),
          ),
          const Gap(24),
          // Placeholder for uploader UI; implement later
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'Zone de dépôt / sélection de fichiers (à implémenter)',
                style: TextStyle(color: Color(0xFF6B7280)),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
