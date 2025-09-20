import 'package:emb_mission_dashboard/features/home/widgets/home_footer.dart';
import 'package:emb_mission_dashboard/features/home/widgets/home_header.dart';
import 'package:emb_mission_dashboard/features/home/widgets/home_hero_section.dart';
import 'package:emb_mission_dashboard/features/home/widgets/webradio_preview_card.dart';
import 'package:emb_mission_dashboard/features/home/widgets/webtv_preview_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFD7EBF9),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HomeHeader(),
              Column(
                children: [
                  Gap(40),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: HomeHeroSection(),
                  ),
                  Gap(40),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24 * 4),
                    child: PreviewSection(),
                  ),
                  Gap(20),
                  HomeFooter(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PreviewSection extends StatelessWidget {
  const PreviewSection({super.key});
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 900;
        if (isWide) {
          return const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: WebTvPreviewCard()),
              Gap(24),
              Expanded(flex: 2, child: WebRadioPreviewCard()),
            ],
          );
        }
        return const Column(
          children: [
            WebTvPreviewCard(),
            Gap(24),
            WebRadioPreviewCard(),
          ],
        );
      },
    );
  }
}
