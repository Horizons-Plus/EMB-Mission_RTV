import 'package:emb_mission_dashboard/core/widgets/topbar_widgets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class SettingsWebTvPage extends StatelessWidget {
  const SettingsWebTvPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SettingsTopBar(currentTab: _SettingsTab.webtv),
          Divider(height: 32),
          Text(
            'Paramètres de flux',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111827),
            ),
          ),
          Gap(6),
          Text(
            '''Utilisez ces informations pour configurer votre logiciel de streaming (OBS, etc.).''',
            style: TextStyle(color: Color(0xFF6B7280)),
          ),
          Gap(16),
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _LabeledField(
                  label: 'Clé de flux',
                  value: 'live_45681321_aBcDeFgHiJkLmNoPqRsTuV',
                ),
                Gap(12),
                _LabeledField(
                  label: 'URL du serveur RTMP',
                  value: 'rtmp://live.emb-mission-rtv.com/app',
                ),
                Gap(12),
                _LabeledField(
                  label: 'URL du flux public (M3U8)',
                  value: 'https://stream.emb-mission-rtv.com/hls/stream.m3u8',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsWebRadioPage extends StatelessWidget {
  const SettingsWebRadioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SettingsTopBar(currentTab: _SettingsTab.webradio),
          Divider(height: 32),
          Text(
            'Paramètres de Diffusion',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111827),
            ),
          ),
          Gap(6),
          Text(
            '''Utilisez ces informations pour configurer votre logiciel de streaming (ex: BUTT, AltaCast).''',
            style: TextStyle(color: Color(0xFF6B7280)),
          ),
          Gap(16),
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TwoFieldsRow(
                  left: _LabeledField(
                    label: 'Adresse du serveur',
                    value: 'stream.emb-mission-rtv.com',
                  ),
                  right: _LabeledField(
                    label: 'Point de montage',
                    value: '/live',
                  ),
                ),
                Gap(12),
                _TwoFieldsRow(
                  left: _LabeledField(label: 'Port', value: '8000'),
                  right: _LabeledField(
                    label: "Nom d'utilisateur",
                    value: 'source',
                  ),
                ),
                Gap(12),
                _LabeledField(
                  label: 'Mot de passe (Clé de diffusion)',
                  value: '************',
                  obfuscated: true,
                ),
                Gap(12),
                _LabeledField(
                  label: 'URL du flux M3U (pour les auditeurs)',
                  value:
                      'https://stream.emb-mission-rtv.com/public/webradio.m3u',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum _SettingsTab { webtv, webradio }

class _SettingsTopBar extends StatelessWidget {
  const _SettingsTopBar({required this.currentTab});
  final _SettingsTab currentTab;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Paramètres',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Color(0xFF111827),
            ),
          ),
        ),
        const StartLiveButton(),
        const Gap(10),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none),
          tooltip: 'Notifications',
        ),
        const Gap(10),
        const UserProfileChip(),
        const Gap(16),
        // Tabs
        _TabButton(
          label: 'WebTV',
          selected: currentTab == _SettingsTab.webtv,
          onTap: () => context.go('/settings/webtv'),
        ),
        const Gap(8),
        _TabButton(
          label: 'WebRadio',
          selected: currentTab == _SettingsTab.webradio,
          onTap: () => context.go('/settings/webradio'),
        ),
      ],
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({required this.label, this.selected = false, this.onTap});
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF111827) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: selected ? null : Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : const Color(0xFF111827),
          ),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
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
      child: child,
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.value,
    this.obfuscated = false,
  });
  final String label;
  final String value;
  final bool obfuscated;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF6B7280))),
        const Gap(6),
        TextField(
          readOnly: true,
          obscureText: obfuscated,
          controller: TextEditingController(text: value),
          decoration: InputDecoration(
            suffixIcon: IconButton(
              icon: const Icon(Icons.copy),
              onPressed: () {},
              tooltip: 'Copier',
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            isDense: true,
          ),
        ),
      ],
    );
  }
}

class _TwoFieldsRow extends StatelessWidget {
  const _TwoFieldsRow({required this.left, required this.right});
  final Widget left;
  final Widget right;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: left),
        const SizedBox(width: 12),
        Expanded(child: right),
      ],
    );
  }
}
