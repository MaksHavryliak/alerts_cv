part of 'alerts_bloc.dart';

abstract class AlertsEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadAlertsEvent extends AlertsEvent {}
