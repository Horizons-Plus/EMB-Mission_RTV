import 'package:emb_mission_dashboard/features/webtv/widgets/copy_field.dart';
import 'package:emb_mission_dashboard/features/webtv/widgets/player_preview.dart';
import 'package:emb_mission_dashboard/features/webtv/widgets/section_card.dart';
import 'package:emb_mission_dashboard/features/webtv/widgets/social_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class WebtvPage extends StatelessWidget {
  const WebtvPage({super.key});

  @override
  Widget build(BuildContext context) {
    const embedCode =
        '<iframe src="https://embed.emb-mission-rtv.com/player/a1b2c3d4" width="100%" height="100%" frameborder="0" allowfullscreen></iframe>';
    const directLink = 'https://emb-mission-rtv.com/live/a1b2c3d4';

    return const SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aperçu du Lecteur WebTV',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                Gap(12),
                PlayerPreview(),
                Gap(20),
                Text(
                  'Intégrer sur votre site (iFrame)',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                Gap(8),
                CopyField(
                  value: embedCode,
                  buttonLabel: 'Copier code',
                  icon: Icons.copy,
                ),
                Gap(16),
                Text(
                  'Partager le lien direct',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                Gap(8),
                CopyField(
                  value: directLink,
                  buttonLabel: 'Copier lien',
                  icon: Icons.link,
                ),
                Gap(16),
                Text(
                  'Partager sur les réseaux sociaux',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                Gap(12),
                Wrap(
                  spacing: 16,
                  runSpacing: 10,
                  children: [
                    SocialButton(
                      color: Color(0xFF1877F2),
                      icon: Icons.facebook,
                      label: 'Facebook',
                    ),
                    SocialButton(
                      color: Color(0xFF1DA1F2),
                      icon: Icons.alternate_email,
                      label: 'Twitter / X',
                    ),
                    SocialButton(
                      color: Color(0xFF25D366),
                      icon: Icons.chat,
                      label: 'WhatsApp',
                    ),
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
