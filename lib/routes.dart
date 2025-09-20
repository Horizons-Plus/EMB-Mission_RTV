import 'package:emb_mission_dashboard/core/shared/theme/app_theme.dart';
import 'package:emb_mission_dashboard/features/analytics/view/analytics_page.dart';
import 'package:emb_mission_dashboard/features/auth/view/forget_password_page.dart';
import 'package:emb_mission_dashboard/features/auth/view/login_page.dart';
import 'package:emb_mission_dashboard/features/auth/view/register_page.dart';
import 'package:emb_mission_dashboard/features/contents/view/add_content_page.dart';
import 'package:emb_mission_dashboard/features/contents/view/contents_page.dart';
import 'package:emb_mission_dashboard/features/dashboard/view/dashboard_page.dart';
import 'package:emb_mission_dashboard/features/diffusionlive/view/diffusionlive_page.dart';
import 'package:emb_mission_dashboard/features/home/view/home_page.dart';
import 'package:emb_mission_dashboard/features/profile/view/profile_page.dart';
import 'package:emb_mission_dashboard/features/settings/view/settings_page.dart';
import 'package:emb_mission_dashboard/features/webradio/view/webradio_page.dart';
import 'package:emb_mission_dashboard/features/webtv/view/webtv_page.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'shell',
);

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/auth',
      builder: (context, state) => const LoginPage(),
      routes: [
        GoRoute(
          path: 'register',
          builder: (context, state) => const RegisterPage(),
        ),
        GoRoute(
          path: 'forget-password',
          builder: (context, state) => const ForgetPasswordPage(),
        ),
      ],
    ),
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) =>
          ScaffoldWithMainNavigationBar(child: child),
      routes: [
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => const DashboardPage(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfilePage(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsPage(),
        ),
        GoRoute(
          path: '/contents',
          builder: (context, state) => const ContentsPage(),
          routes: [
            GoRoute(
              path: 'add',
              builder: (context, state) => const AddContentPage(),
            ),
          ],
        ),
        GoRoute(
          path: '/diffusionlive',
          builder: (context, state) => const DiffusionlivePage(),
        ),
        GoRoute(
          path: '/analytics',
          builder: (context, state) => const AnalyticsPage(),
        ),
        GoRoute(
          path: '/webtv',
          builder: (context, state) => const WebtvPage(),
        ),
        GoRoute(
          path: '/webradio',
          builder: (context, state) => const WebradioPage(),
        ),
      ],
    ),
  ],
);

class ScaffoldWithMainNavigationBar extends StatelessWidget {
  const ScaffoldWithMainNavigationBar({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            Container(
              width: size.width * 0.15,
              decoration: const BoxDecoration(
                color: Color(0xFFF2F6FA),
                border: Border(
                  right: BorderSide(color: Color(0xFFE3E8EF)),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.bgBlueColor,
                    ),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/logo.png',
                        ),
                        const Text(
                          'EMB-MISSION',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(10),
                  const SidebarNavTile(
                    icon: Icons.home,
                    label: 'Dashboard',
                    route: '/dashboard',
                  ),
                  const SidebarNavTile(
                    icon: Icons.live_tv,
                    label: 'WebTV',
                    route: '/webtv',
                  ),
                  const SidebarNavTile(
                    icon: Icons.radio,
                    label: 'WebRadio',
                    route: '/webradio',
                  ),
                  const SidebarNavTile(
                    icon: Icons.trending_up,
                    label: 'Analytics',
                    route: '/analytics',
                  ),
                  const SidebarNavTile(
                    icon: Icons.wifi_tethering,
                    label: 'Diffusion Live',
                    route: '/diffusionlive',
                  ),
                  const SidebarNavTile(
                    icon: Icons.folder,
                    label: 'Contenu',
                    route: '/contents',
                  ),
                  const SidebarNavTile(
                    icon: Icons.settings,
                    label: 'Paramètres',
                    route: '/settings',
                  ),
                ],
              ),
            ),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}

class SidebarNavTile extends StatelessWidget {
  const SidebarNavTile({
    required this.icon,
    required this.label,
    required this.route,
    super.key,
  });

  final IconData icon;
  final String label;
  final String route;

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final isSelected = location == route || location.startsWith(route);

    const selectedBg = Color(0xFFB4E3F9);
    const selectedFg = Color(0xFF2F3B52);
    const unselectedFg = Color(0xFF4A5568);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),

          onTap: () => context.go(route),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? selectedBg : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isSelected ? selectedFg : unselectedFg,
                  size: 22,
                ),
                const Gap(12),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w500,
                      color: isSelected ? selectedFg : unselectedFg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
