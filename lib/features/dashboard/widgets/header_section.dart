import 'package:emb_mission_dashboard/core/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

/// Top greeting banner for the dashboard.
class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.blueColor.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bienvenue, Anne !',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Gap(8),
                const Row(
                  children: [
                    Icon(Icons.circle, size: 10, color: Color(0xFF94A3B8)),
                    Gap(8),
                    Text('Vous êtes HORS LIGNE'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
