import 'package:alerts_cv/core/theme/app_colors.dart';
import 'package:alerts_cv/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppNavigation extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const AppNavigation({super.key, required this.navigationShell});

  void _onItemTapped(BuildContext context, int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: ClipRRect(
        child: BottomNavigationBar(
          backgroundColor: AppColors.surface,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: const Icon(Icons.warning_rounded),
              label: LocaleKeys.nav_alerts.tr(),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.newspaper),
              label: LocaleKeys.nav_news.tr(),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.map),
              label: LocaleKeys.nav_map.tr(),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.settings),
              label: LocaleKeys.nav_settings.tr(),
            ),
          ],
          currentIndex: navigationShell.currentIndex,
          selectedItemColor: AppColors.warning,
          unselectedItemColor: AppColors.textHint,
          onTap: (index) => _onItemTapped(context, index),
        ),
      ),
    );
  }
}
