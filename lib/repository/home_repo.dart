import 'package:news_c15_friday/models/NewsResponse.dart';
import 'package:news_c15_friday/models/source_model.dart';

abstract class HomeRepo {
  Future<SourcesResponse> getSources(String catId);

  Future<NewsResponse> getNews(String sourceId);
}
