import 'package:emb_mission_dashboard/core/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

/// Row (or wrapped grid) of KPI statistic cards on the dashboard.
class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isNarrow = size.width < 900;
    const items = [
      _StatData(icon: Icons.groups, label: 'Audience live', value: '1,254'),
      _StatData(
        icon: Icons.remove_red_eye,
        label: 'Vues totales (30j)',
        value: '142,8k',
      ),
      _StatData(
        icon: Icons.timer,
        label: 'Durée diffusion (30j)',
        value: '89h 45m',
      ),
      _StatData(icon: Icons.favorite, label: 'Engagement', value: '8.2k'),
    ];

    if (isNarrow) {
      return Wrap(
        spacing: 16,
        runSpacing: 16,
        children: items
            .map((e) => _StatCard(data: e, width: size.width / 2 - 32))
            .toList(),
      );
    }

    return Row(
      children: [
        for (final d in items) ...[
          Expanded(child: _StatCard(data: d)),
          if (d != items.last) const Gap(16),
        ],
      ],
    );
  }
}

class _StatData {
  const _StatData({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.data, this.width});
  final _StatData data;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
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
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.blueColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(data.icon, color: const Color(0xFF2F3B52)),
          ),
          const Gap(16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.value,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Gap(4),
              Text(
                data.label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
