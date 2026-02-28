import 'package:alerts_cv/features/alerts/domain/entities/region_alert.dart';

abstract class AlertsRepository {
  Future<List<RegionAlert>> getAlerts();
}
