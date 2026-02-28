import 'package:alerts_cv/features/alerts/domain/entities/region_alert.dart';
import 'package:alerts_cv/features/alerts/domain/repositories/alerts_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'alerts_event.dart';
part 'alerts_state.dart';

class AlertsBloc extends Bloc<AlertsEvent, AlertsState> {
  final AlertsRepository repository;
  AlertsBloc({required this.repository}) : super(AlertsInitial()) {
    on<LoadAlertsEvent>((event, emit) async {
      emit(AlertsLoading());
      try {
        final alerts = await repository.getAlerts();
        emit(AlertsLoaded(alerts));
      } catch (e) {
        emit(AlertsError("Не вдалося завантажити дані: $e"));
      }
    });
  }
}
