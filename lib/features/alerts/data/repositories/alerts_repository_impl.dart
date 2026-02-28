import 'package:alerts_cv/core/network/alerts/alerts_base.dart';
import 'package:alerts_cv/features/alerts/domain/entities/alerts_status.dart';
import 'package:alerts_cv/features/alerts/domain/entities/region_alert.dart';
import 'package:alerts_cv/features/alerts/domain/repositories/alerts_repository.dart';
import 'package:alerts_cv/generated/locale_keys.g.dart';

class AlertsRepositoryImpl implements AlertsRepository {
  final AlertsRemoteDataSource remoteDataSource;

  AlertsRepositoryImpl({required this.remoteDataSource});

  static const List<String> _orderedRegions = [
    LocaleKeys.regions_crimea,
    LocaleKeys.regions_volyn,
    LocaleKeys.regions_vinnytsia,
    LocaleKeys.regions_dnipro,
    LocaleKeys.regions_donetsk,
    LocaleKeys.regions_zhytomyr,
    LocaleKeys.regions_zakarpattia,
    LocaleKeys.regions_zaporizhzhia,
    LocaleKeys.regions_ivano_frankivsk,
    LocaleKeys.regions_kyiv_city,
    LocaleKeys.regions_kyiv,
    LocaleKeys.regions_kirovohrad,
    LocaleKeys.regions_luhansk,
    LocaleKeys.regions_lviv,
    LocaleKeys.regions_mykolaiv,
    LocaleKeys.regions_odesa,
    LocaleKeys.regions_poltava,
    LocaleKeys.regions_rivne,
    LocaleKeys.regions_sevastopol_city,
    LocaleKeys.regions_sumy,
    LocaleKeys.regions_ternopil,
    LocaleKeys.regions_kharkiv,
    LocaleKeys.regions_kherson,
    LocaleKeys.regions_khmelnytskyi,
    LocaleKeys.regions_cherkasy,
    LocaleKeys.regions_chernivtsi,
    LocaleKeys.regions_chernihiv,
  ];

  @override
  Future<List<RegionAlert>> getAlerts() async {
    try {
      String alertString = await remoteDataSource.getAlertsString();
      alertString = alertString.replaceAll('"', '');
      final List<RegionAlert> alerts = [];
      final now = DateTime.now();

      for (int i = 0; i < _orderedRegions.length; i++) {
        if (i >= alertString.length) break;

        final charCode = alertString[i];
        final status = _mapCharToStatus(charCode);

        alerts.add(
          RegionAlert(
            name: _orderedRegions[i],
            status: status,
            lastUpdate: now,
          ),
        );
      }

      alerts.sort((a, b) {
        if (a.isDanger && !b.isDanger) return -1;
        if (!a.isDanger && b.isDanger) return 1;
        return 0;
      });

      return alerts;
    } catch (e) {
      throw Exception('Failed to process alerts: $e');
    }
  }

  AlertStatus _mapCharToStatus(String char) {
    switch (char.toUpperCase()) {
      case 'A':
        return AlertStatus.active;
      case 'P':
        return AlertStatus.partial;
      case 'N':
        return AlertStatus.none;
      default:
        return AlertStatus.unknown;
    }
  }
}
