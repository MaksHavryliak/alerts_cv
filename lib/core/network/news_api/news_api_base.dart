import 'package:alerts_cv/features/news/data/data_source/models/news_dto/news_dto.dart';

abstract interface class NewsApiBase {
  Future<NewsDto> getTopNews();
}
