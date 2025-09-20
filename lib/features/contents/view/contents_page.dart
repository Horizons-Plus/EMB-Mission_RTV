import 'package:emb_mission_dashboard/core/widgets/topbar_widgets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class ContentsPage extends StatelessWidget {
  const ContentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _TopBar(),
          const Divider(height: 32),
          const Text(
            'Médiathèque',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111827),
            ),
          ),
          const Gap(6),
          const Text(
            "Gérez l'ensemble de vos contenus vidéos et audios.",
            style: TextStyle(color: Color(0xFF6B7280)),
          ),
          const Gap(20),
          Row(
            children: [
              const _TabPill(
                icon: Icons.ondemand_video,
                label: 'Vidéos',
                selected: true,
              ),
              const Gap(12),
              const _TabPill(icon: Icons.audiotrack, label: 'Audios'),
              const Spacer(),
              OutlinedButton.icon(
                onPressed: () => context.go('/contents/add'),
                icon: const Icon(Icons.add),
                label: const Text('Ajouter un contenu'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                ),
              ),
            ],
          ),
          const Gap(14),
          const _ContentsCard(items: _demoItems),
        ],
      ),
    );
  }
}

// ————————————————— Widgets —————————————————

class _TopBar extends StatelessWidget {
  const _TopBar();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Search
        Expanded(
          child: Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: Color(0xFF9CA3AF)),
                Gap(8),
                Expanded(
                  child: Text(
                    'Rechercher un contenu…',
                    style: TextStyle(color: Color(0xFF9CA3AF)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
        const Gap(16),
        // Start Live
        const StartLiveButton(),
        const Gap(10),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none),
          tooltip: 'Notifications',
        ),
        const Gap(10),
        const UserProfileChip(),
      ],
    );
  }
}

class _TabPill extends StatelessWidget {
  const _TabPill({
    required this.icon,
    required this.label,
    this.selected = false,
  });
  final IconData icon;
  final String label;
  final bool selected;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF111827) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: selected ? null : Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: selected ? Colors.white : const Color(0xFF111827),
          ),
          const Gap(8),
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : const Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContentsCard extends StatelessWidget {
  const _ContentsCard({required this.items});
  final List<_Item> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          // Header row
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: const BoxDecoration(
              color: Color(0xFFF9FAFB),
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: const Row(
              children: [
                Expanded(flex: 6, child: _HeaderLabel('Nom')),
                Expanded(flex: 2, child: _HeaderLabel('Durée')),
                Expanded(flex: 2, child: _HeaderLabel("Date d'ajout")),
                SizedBox(width: 80, child: _HeaderLabel('Actions')),
              ],
            ),
          ),

          for (final item in items) _ContentRow(item: item),

          // Footer
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: _CardFooter(),
          ),
        ],
      ),
    );
  }
}

class _HeaderLabel extends StatelessWidget {
  const _HeaderLabel(this.text);
  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF6B7280),
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _ContentRow extends StatelessWidget {
  const _ContentRow({required this.item});
  final _Item item;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: Color(0xFFF3F4F6)),
        ),
      ),
      child: Row(
        children: [
          // Title cell
          Expanded(
            flex: 6,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    item.thumbnail,
                    width: 96,
                    height: 56,
                    fit: BoxFit.cover,
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF111827),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        item.subtitle,
                        style: const TextStyle(color: Color(0xFF9CA3AF)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Duration
          Expanded(
            flex: 2,
            child: Text(
              item.duration,
              style: const TextStyle(color: Color(0xFF111827)),
            ),
          ),
          // Date
          Expanded(
            flex: 2,
            child: Text(
              item.date,
              style: const TextStyle(color: Color(0xFF111827)),
            ),
          ),
          // Actions
          const SizedBox(
            width: 80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(Icons.edit_outlined, size: 18, color: Color(0xFF6B7280)),
                Gap(10),
                Icon(
                  Icons.play_arrow_rounded,
                  size: 20,
                  color: Color(0xFF6B7280),
                ),
                Gap(10),
                Icon(Icons.delete_outline, size: 18, color: Color(0xFFEF4444)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CardFooter extends StatelessWidget {
  const _CardFooter();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Affiche 1-3 sur 15',
            style: TextStyle(color: Color(0xFF6B7280)),
          ),
        ),
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          ),
          child: const Text('Précédent'),
        ),
        const Gap(10),
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          ),
          child: const Text('Suivant'),
        ),
      ],
    );
  }
}

// ————————————————— Demo data —————————————————

class _Item {
  const _Item({
    required this.thumbnail,
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.date,
  });
  final String thumbnail;
  final String title;
  final String subtitle;
  final String duration;
  final String date;
}

const _demoItems = <_Item>[
  _Item(
    thumbnail:
        'https://images.unsplash.com/photo-1516245834210-c4c142787335?w=300&h=200&fit=crop&auto=format&q=60',
    title: 'Culte en direct - Dimanche matin',
    subtitle: 'Session du 05/09/2025',
    duration: '01:25:40',
    date: '05 Sep 2025',
  ),
  _Item(
    thumbnail:
        'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?w=300&h=200&fit=crop&auto=format&q=60',
    title: 'Interview exclusive du Pasteur G.',
    subtitle: 'Témoignages',
    duration: '00:18:22',
    date: '02 Sep 2025',
  ),
  _Item(
    thumbnail:
        'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=300&h=200&fit=crop&auto=format&q=60',
    title: "L'école du dimanche : L'arche de Noé",
    subtitle: 'Programme jeunesse',
    duration: '00:08:15',
    date: '28 Aug 2025',
  ),
];
