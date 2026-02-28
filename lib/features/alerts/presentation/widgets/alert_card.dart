import 'package:alerts_cv/core/theme/app_colors.dart';
import 'package:alerts_cv/features/alerts/domain/entities/alerts_status.dart';
import 'package:alerts_cv/features/alerts/domain/entities/region_alert.dart';
import 'package:alerts_cv/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AlertCard extends StatelessWidget {
  final RegionAlert alert;

  const AlertCard({super.key, required this.alert});

  @override
  Widget build(BuildContext context) {
    final bool isDanger = alert.isDanger;
    final bool isPartial = alert.status == AlertStatus.partial;

    // Кольорова схема
    final Color bgColor = isDanger
        ? (isPartial ? AppColors.warningSurface : AppColors.dangerSurface)
        : AppColors.safeSurface;

    final Color borderColor = isDanger
        ? (isPartial ? AppColors.warningBorder : AppColors.dangerBorder)
        : AppColors.safeBorder;

    final Color iconColor = isDanger
        ? (isPartial ? AppColors.warning : AppColors.danger)
        : AppColors.safe;

    String statusText;
    if (alert.status == AlertStatus.active) {
      statusText = LocaleKeys.alerts_air_alarm.tr();
    } else if (alert.status == AlertStatus.partial) {
      statusText = LocaleKeys.alerts_partial_anxiety.tr();
    } else {
      statusText = LocaleKeys.alerts_reflection_of_alarm.tr();
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: borderColor.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Іконка
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.15),
                shape: BoxShape.circle,
                border: Border.all(
                  color: iconColor.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: Icon(
                isDanger ? Icons.warning_rounded : Icons.shield_outlined,
                color: iconColor,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            // Текстова інформація
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    alert.name.tr(),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: iconColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          statusText,
                          style: TextStyle(
                            color: iconColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Індикатор статусу
            if (isDanger)
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.circle,
                  color: iconColor,
                  size: 14,
                ),
              ),
          ],
        ),
      ),
    );
  }
}