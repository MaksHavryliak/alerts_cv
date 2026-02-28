import 'package:alerts_cv/core/theme/app_colors.dart';
import 'package:alerts_cv/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:alerts_cv/features/settings/widgets/feature_card.dart';
import 'package:alerts_cv/generated/locale_keys.g.dart';
import 'package:alerts_cv/router/page_names.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    logaut() {
      context.read<AuthBloc>().add(AuthSignedOut());
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(
          LocaleKeys.nav_settings.tr(),
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FeatureCard(
            title: LocaleKeys.settings_language.tr(),
            subtitle: LocaleKeys.settings_lang_subtitle.tr(),
            onTap: () => context.goNamed(ScreenNames.language),
            icon: Icons.arrow_forward_ios,
            iconBackgroundColor: AppColors.surface,  // ✅ нова назва параметру
          ),
          const SizedBox(height: 16),
          FeatureCard(
            title: LocaleKeys.settings_logout.tr(),
            onTap: () => logaut(),
            textColor: Colors.red,
            colorCard: const Color.fromARGB(255, 146, 48, 41),
            icon: Icons.logout,
            iconColor: Colors.red,
          ),
        ],
      ),
    );
  }
}
