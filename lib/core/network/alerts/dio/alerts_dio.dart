import 'package:alerts_cv/core/network/alerts/alerts_base.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart' as dotenv;

class AlertsRemoteDataSourceImpl implements AlertsRemoteDataSource {
  final Dio dio;

  AlertsRemoteDataSourceImpl({required this.dio});

  String get _apiToken => dotenv.dotenv.env['API_TOKEN'] ?? '';
  @override
  Future<String> getAlertsString() async {
    try {
      final response = await dio.get(
        '/v1/iot/active_air_raid_alerts_by_oblast.json',
        queryParameters: {'token': _apiToken},
        options: Options(responseType: ResponseType.plain),
      );
      if (response.data == null) {
        throw Exception('Дані відсутні');
      }

      return response.data.toString();
    } on DioException catch (e) {
      throw Exception('Помилка мережі: ${e.message}');
    }
  }
}
