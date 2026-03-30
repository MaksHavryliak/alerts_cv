import 'package:alerts_cv/core/theme/app_colors.dart';
import 'package:alerts_cv/core/widgets/widgets.dart';
import 'package:alerts_cv/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class _LanguageOption {
  const _LanguageOption({
    required this.code,
    required this.flag,
  });

  final String code;
  final String flag;
}

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  static const _languages = [
    _LanguageOption(code: 'uk', flag: '🇺🇦'),
    _LanguageOption(code: 'pl', flag: '🇵🇱'),
    _LanguageOption(code: 'en', flag: '🇬🇧'),
  ];

  late String _selectedLanguage;
  bool _isLoading = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _selectedLanguage = context.locale.languageCode;
  }

  String _labelFor(String code) => switch (code) {
    'uk' => LocaleKeys.localization_ukrainian.tr(),
    'pl' => LocaleKeys.localization_polish.tr(),
    _    => LocaleKeys.localization_english.tr(),
  };

  Future<void> _changeLanguage(String languageCode) async {
    if (_selectedLanguage == languageCode) return;

    setState(() => _isLoading = true);

    await context.setLocale(Locale(languageCode));
    if (!mounted) return;

    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;

    setState(() {
      _selectedLanguage = languageCode;
      _isLoading = false;
    });
    RestartWidget.restartApp(context);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(LocaleKeys.settings_language.tr()),
            backgroundColor: AppColors.surface,
            iconTheme: const IconThemeData(color: AppColors.textPrimary),
          ),
          body: AbsorbPointer(
            absorbing: _isLoading,
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _languages.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final lang = _languages[index];
                final isSelected = _selectedLanguage == lang.code;

                return FeatureCard(
                  title: '${lang.flag}  ${_labelFor(lang.code)}',
                  onTap: () => _changeLanguage(lang.code),
                  icon: isSelected ? Icons.check_rounded : null,
                  iconBackgroundColor:
                      isSelected ? AppColors.warningSurface : null,
                );
              },
            ),
          ),
        ),
        if (_isLoading)
          const Positioned.fill(
            child: ColoredBox(
              color: Colors.black54,
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }
}