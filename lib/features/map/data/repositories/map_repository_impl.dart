import 'package:alerts_cv/features/map/data/models/map_url_model.dart';
import 'package:alerts_cv/features/map/domain/entities/map_url_entity.dart';
import 'package:alerts_cv/features/map/domain/repositories/map_repository.dart';

class MapRepositoryImpl implements MapRepository {
    static const _mapUrl = 'https://deepstatemap.live/';
  @override
  MapUrlEntity getMapUrl() => MapUrlModel(url: _mapUrl);
}
