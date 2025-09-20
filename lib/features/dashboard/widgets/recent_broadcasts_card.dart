import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class RecentBroadcastsCard extends StatelessWidget {
  const RecentBroadcastsCard({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      _Recent(
        'Live Spécial Pâques',
        'Il y a 2 jours',
        Icons.stop_circle,
        Color(0xFFEF4444),
      ),
      _Recent(
        'Émission "Bonne Nouvelle"',
        'Il y a 4 jours',
        Icons.smart_display,
        Color(0xFF60A5FA),
      ),
      _Recent(
        'Culte du Dimanche',
        'Il y a 6 jours',
        Icons.calendar_today,
        Color(0xFFF59E0B),
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.history, color: Color(0xFF38BDF8)),
              Gap(8),
              Text(
                'Diffusions récentes',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const Gap(12),
          for (final it in items) ...[
            _RecentTile(item: it),
            if (it != items.last) const Divider(height: 20),
          ],
        ],
      ),
    );
  }
}

class _Recent {
  const _Recent(this.title, this.subtitle, this.icon, this.color);
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class _RecentTile extends StatelessWidget {
  const _RecentTile({required this.item});
  final _Recent item;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: item.color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(item.icon, color: item.color),
        ),
        const Gap(12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const Gap(4),
              Text(
                item.subtitle,
                style: const TextStyle(color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
        const Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
      ],
    );
  }
}
