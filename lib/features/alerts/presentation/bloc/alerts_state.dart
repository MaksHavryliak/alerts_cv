part of 'alerts_bloc.dart';

abstract class AlertsState extends Equatable {
  @override
  List<Object> get props => [];
}

class AlertsInitial extends AlertsState {}

class AlertsLoading extends AlertsState {}

class AlertsLoaded extends AlertsState {
  final List<RegionAlert> alerts;
  AlertsLoaded(this.alerts);
  @override
  List<Object> get props => [alerts];
}

class AlertsError extends AlertsState {
  final String message;
  AlertsError(this.message);
  @override
  List<Object> get props => [message];
}
