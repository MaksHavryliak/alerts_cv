import 'package:alerts_cv/core/theme/app_colors.dart';
import 'package:alerts_cv/generated/locale_keys.g.dart';
import 'package:cupertino_native/cupertino_native.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppNavigation extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const AppNavigation({super.key, required this.navigationShell});

  @override
  State<AppNavigation> createState() => _AppNavigationState();
}

class _AppNavigationState extends State<AppNavigation> {
  void _onItemTapped(int index) {
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: widget.navigationShell,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: CNTabBar(
              items: [
                CNTabBarItem(
                  label: LocaleKeys.nav_alerts.tr(),
                  icon: const CNSymbol('exclamationmark.triangle.fill'),
                ),
                CNTabBarItem(
                  label: LocaleKeys.nav_news.tr(),
                  icon: const CNSymbol('newspaper.fill'),
                ),
                CNTabBarItem(
                  label: LocaleKeys.nav_settings.tr(),
                  icon: const CNSymbol('gearshape.fill'),
                ),
                CNTabBarItem(
                  label: LocaleKeys.nav_account.tr(),
                  icon: const CNSymbol('person.fill'),
                ),
              ],
              currentIndex: widget.navigationShell.currentIndex,
              tint: AppColors.warning,
              height: 85,
              onTap: _onItemTapped,
            ),
          ),
        ],
      ),
    );
  }
}