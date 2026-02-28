import 'package:alerts_cv/features/alerts/domain/entities/alerts_status.dart';
import 'package:equatable/equatable.dart';

class RegionAlert extends Equatable {
  final String name;
  final AlertStatus status;
  final DateTime lastUpdate;
  const RegionAlert({
    required this.name,
    required this.status,
    required this.lastUpdate,
  });
  bool get isDanger =>
      status == AlertStatus.active || status == AlertStatus.partial;
  @override
  List<Object?> get props => [name, status, lastUpdate];
}
