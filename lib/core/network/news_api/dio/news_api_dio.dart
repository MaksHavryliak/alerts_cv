import 'package:alerts_cv/core/network/news_api/news_api_base.dart';
import 'package:alerts_cv/features/news/data/data_source/models/news_dto/news_dto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart' as dotenv;

class NewsApiDio implements NewsApiBase {
  final Dio dio;
  NewsApiDio({required this.dio});


  String get _apiKey => dotenv.dotenv.env['API_KEY'] ?? '';

  @override
  Future<NewsDto> getTopNews() async {
    final response = await dio.get<Map<String, dynamic>>(
      '/v2/everything',
      queryParameters: {
        'q': 'Ukraine',
        'sortBy': 'popularity',
        'apiKey': _apiKey,
      },
    );

    final data = response.data;

    if (data == null) {
      throw Exception('Failed to load top news, ${response.statusCode}');
    }

    return NewsDto.fromJson(data);
  }
}
