import 'package:alerts_cv/features/map/domain/repositories/map_repository.dart';
import 'package:alerts_cv/features/map/presentation/cubit/map_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MapCubit extends Cubit<MapState> {
  final MapRepository _repository;

  MapCubit({required MapRepository repository})
    : _repository = repository,
      super(const MapInitial());

  void loadUrl() {
    final entity = _repository.getMapUrl();
    emit(MapLoading(url: entity.url));
  }

  void onPageStarted() {
    final currentUrl = switch (state) {
      MapLoading(:final url) => url,
      MapLoaded(:final url) => url,
      _ => '',
    };
    emit(MapLoading(url: currentUrl));
  }

  void onPageFinished() {
    final currentUrl = switch (state) {
      MapLoading(:final url) => url,
      _ => '',
    };
    emit(MapLoaded(url: currentUrl));
  }

  void onPageError(String message) {
    emit(MapError(message: message));
  }
}
