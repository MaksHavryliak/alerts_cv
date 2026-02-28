import 'package:alerts_cv/core/network/alerts/alerts_base.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart' as dotenv;

class AlertsRemoteDataSourceImpl implements AlertsRemoteDataSource {
  final Dio dio;

  // 1. Dio приходить ззовні (через GetIt), а не створюється тут
  AlertsRemoteDataSourceImpl({required this.dio});

  // Токен теж краще не тягнути напряму з dotenv тут, але для початку піде
  String get _apiToken => dotenv.dotenv.env['API_TOKEN'] ?? '';
  @override
  Future<String> getAlertsString() async {
    try {
      final response = await dio.get(
        '/v1/iot/active_air_raid_alerts_by_oblast.json',
        queryParameters: {'token': _apiToken},
        // Важливо: якщо API повертає просто текст "ANNN...", треба вказати це
        // Якщо API повертає JSON {"alerts": "ANNN..."}, то це не потрібно
        options: Options(responseType: ResponseType.plain),
      );
      if (response.data == null) {
        throw Exception('Дані відсутні');
      }

      // API повертає рядок "ANNNN..." - ми його і повертаємо
      return response.data.toString();
    } on DioException catch (e) {
      throw Exception('Помилка мережі: ${e.message}');
    }
  }
}
