sealed class MapState {
  const MapState();
}

class MapInitial extends MapState {
  const MapInitial();
}

class MapLoading extends MapState {
  final String url;
  const MapLoading({required this.url});
}

class MapLoaded extends MapState {
  final String url;
  const MapLoaded({required this.url});
}

class MapError extends MapState {
  final String message;
  const MapError({required this.message});
}