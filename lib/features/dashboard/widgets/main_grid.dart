import 'package:emb_mission_dashboard/core/shared/theme/app_theme.dart';
import 'package:emb_mission_dashboard/features/dashboard/widgets/media_library_card.dart';
import 'package:emb_mission_dashboard/features/dashboard/widgets/recent_broadcasts_card.dart';
import 'package:emb_mission_dashboard/features/dashboard/widgets/service_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

/// The main three-column grid: WebTV, WebRadio, and the right sidebar.
class MainGrid extends StatelessWidget {
  const MainGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 1100;
        if (isWide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ServiceCard(
                  badgeText: 'EN DIRECT',
                  badgeColor: AppTheme.redColor,
                  title: 'WebTV',
                  description:
                      '''Votre chaîne WebTV est active. Gérez vos diffusions, playlists et monétisation.''',
                  image: _networkImage(
                    'https://images.unsplash.com/photo-1516245834210-c4c142787335?w=800&q=80&auto=format&fit=crop',
                  ),
                  buttonText: 'Gérer la WebTV',
                  onPressed: () => context.go('/webtv'),
                ),
              ),
              const Gap(16),
              Expanded(
                child: ServiceCard(
                  badgeText: 'HORS LIGNE',
                  badgeColor: const Color(0xFF94A3B8),
                  title: 'WebRadio',
                  description:
                      '''Votre station WebRadio est prête. Configurez vos programmes et lancez le direct.''',
                  image: _networkImage(
                    'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=800&q=80&auto=format&fit=crop',
                  ),
                  buttonText: 'Gérer la WebRadio',
                  onPressed: () => context.go('/webradio'),
                ),
              ),
              const Gap(16),
              const Expanded(
                child: Column(
                  children: [
                    MediaLibraryCard(),
                    Gap(16),
                    RecentBroadcastsCard(),
                  ],
                ),
              ),
            ],
          );
        }

        // Narrow layout: stack vertically
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ServiceCard(
              badgeText: 'EN DIRECT',
              badgeColor: AppTheme.redColor,
              title: 'WebTV',
              description:
                  '''Votre chaîne WebTV est active. Gérez vos diffusions, playlists et monétisation.''',
              image: _networkImage(
                'https://images.unsplash.com/photo-1516245834210-c4c142787335?w=800&q=80&auto=format&fit=crop',
              ),
              buttonText: 'Gérer la WebTV',
              onPressed: () => context.go('/webtv'),
            ),
            const Gap(16),
            ServiceCard(
              badgeText: 'HORS LIGNE',
              badgeColor: const Color(0xFF94A3B8),
              title: 'WebRadio',
              description:
                  '''Votre station WebRadio est prête. Configurez vos programmes et lancez le direct.''',
              image: _networkImage(
                'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=800&q=80&auto=format&fit=crop',
              ),
              buttonText: 'Gérer la WebRadio',
              onPressed: () => context.go('/webradio'),
            ),
            const Gap(16),
            const MediaLibraryCard(),
            const Gap(16),
            const RecentBroadcastsCard(),
          ],
        );
      },
    );
  }
}

Image _networkImage(String url) {
  return Image.network(
    url,
    height: 140,
    width: double.infinity,
    fit: BoxFit.cover,
    loadingBuilder: (context, child, progress) {
      if (progress == null) return child;
      return const SizedBox(
        height: 140,
        child: Center(child: CircularProgressIndicator()),
      );
    },
    errorBuilder: (context, error, stackTrace) => const SizedBox(
      height: 140,
      child: Center(child: Icon(Icons.error)),
    ),
  );
}
