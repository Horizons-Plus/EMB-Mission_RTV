import 'package:emb_mission_dashboard/core/widgets/topbar_widgets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultTabController(
      length: 4,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top header
            Row(
              children: [
                Expanded(
                  child: _HeaderTitle(),
                ),
                StartLiveButton(),
                Gap(10),
                _NotificationsButton(),
                Gap(10),
                UserProfileChip(),
              ],
            ),
            Divider(height: 32),
            _SettingsTabs(),
            Expanded(
              child: _SettingsTabViews(),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderTitle extends StatelessWidget {
  const _HeaderTitle();
  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Paramètres',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: Color(0xFF111827),
          ),
        ),
        Gap(6),
        Text(
          'Gérez vos clés de flux et configurations.',
          style: TextStyle(color: Color(0xFF6B7280)),
        ),
      ],
    );
  }
}

class _NotificationsButton extends StatelessWidget {
  const _NotificationsButton();
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {},
      icon: const Icon(Icons.notifications_none),
      tooltip: 'Notifications',
    );
  }
}

class _SettingsTabs extends StatelessWidget {
  const _SettingsTabs();
  @override
  Widget build(BuildContext context) {
    return const TabBar(
      isScrollable: true,
      labelColor: Color(0xFF111827),
      unselectedLabelColor: Color(0xFF6B7280),
      indicatorColor: Color(0xFF111827),
      tabs: [
        Tab(text: 'WebTV'),
        Tab(text: 'WebRadio'),
        Tab(text: 'Profil'),
        Tab(text: 'Facturation'),
      ],
    );
  }
}

class _SettingsTabViews extends StatelessWidget {
  const _SettingsTabViews();
  @override
  Widget build(BuildContext context) {
    return const TabBarView(
      children: [
        _WebTvTab(),
        _WebRadioTab(),
        _ProfileTab(),
        _BillingTab(),
      ],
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
    this.obscure = false,
  });
  final String label;
  final String value;
  final bool obscure;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF6B7280))),
        const Gap(6),
        TextField(
          readOnly: true,
          obscureText: obscure,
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

class _WebTvTab extends StatelessWidget {
  const _WebTvTab();
  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(16),
          _Card(
            child: _WebTvForm(),
          ),
        ],
      ),
    );
  }
}

class _WebTvForm extends StatelessWidget {
  const _WebTvForm();
  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Paramètres de flux',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        Gap(6),
        Text(
          '''Utilisez ces informations pour configurer votre logiciel de streaming (OBS, etc.).''',
          style: TextStyle(color: Color(0xFF6B7280)),
        ),
        Gap(16),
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
    );
  }
}

class _WebRadioTab extends StatelessWidget {
  const _WebRadioTab();
  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(16),
          _Card(
            child: _WebRadioForm(),
          ),
        ],
      ),
    );
  }
}

class _WebRadioForm extends StatelessWidget {
  const _WebRadioForm();
  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Paramètres de Diffusion',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        Gap(6),
        Text(
          '''Utilisez ces informations pour configurer votre logiciel de streaming (ex: BUTT, AltaCast).''',
          style: TextStyle(color: Color(0xFF6B7280)),
        ),
        Gap(16),
        _TwoFieldsRow(
          left: _LabeledField(
            label: 'Adresse du serveur',
            value: 'stream.emb-mission-rtv.com',
          ),
          right: _LabeledField(label: 'Point de montage', value: '/live'),
        ),
        Gap(12),
        _TwoFieldsRow(
          left: _LabeledField(label: 'Port', value: '8000'),
          right: _LabeledField(label: "Nom d'utilisateur", value: 'source'),
        ),
        Gap(12),
        _LabeledField(
          label: 'Mot de passe (Clé de diffusion)',
          value: '************',
          obscure: true,
        ),
        Gap(12),
        _LabeledField(
          label: 'URL du flux M3U (pour les auditeurs)',
          value: 'https://stream.emb-mission-rtv.com/public/webradio.m3u',
        ),
      ],
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab();
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Profil — à implémenter'),
    );
  }
}

class _BillingTab extends StatelessWidget {
  const _BillingTab();
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Facturation — à implémenter'),
    );
  }
}
