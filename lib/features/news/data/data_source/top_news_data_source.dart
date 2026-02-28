import 'package:alerts_cv/core/network/news_api/news_api_base.dart';
import 'package:alerts_cv/features/news/data/data_source/models/news_dto/article.dart';

class TopNewsDataSource {
  TopNewsDataSource({required NewsApiBase newsApi}) : _newsApi = newsApi;

  final NewsApiBase _newsApi;

  Future<List<Article>> getTopNews() async {
    final topNewsDto = await _newsApi.getTopNews();
    return topNewsDto.articles ?? [];
  }
}
