import 'package:news_c15_friday/core/api_manager.dart';
import 'package:news_c15_friday/core/cache_helper.dart';
import 'package:news_c15_friday/core/end_points.dart';
import 'package:news_c15_friday/models/NewsResponse.dart';
import 'package:news_c15_friday/models/source_model.dart';
import 'package:news_c15_friday/repository/home_repo.dart';

class HomeRemoteRepoImpl implements HomeRepo {
  ApiManager apiManager = ApiManager();

  @override
  Future<NewsResponse> getNews(String sourceId) async {
    try {
      var response = await apiManager.getApi(
        EndPoints.everything,
        params: {"sources": sourceId},
      );

      NewsResponse data = NewsResponse.fromJson(response.data);
      await HiveService.saveNewsResponse(data);
      print("NewsResponse saved");
      return data;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<SourcesResponse> getSources(String catId) async {
    try {
      var response = await apiManager.getApi(
        EndPoints.sources,
        params: {"category": catId},
      );
      SourcesResponse result = SourcesResponse.fromJson(response.data);
      await HiveService.saveSourceResponse(result);
      print("SourcesResponse saved");
      return result;
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }
}

class HomeLocalRepoImpl implements HomeRepo {
  @override
  Future<NewsResponse> getNews(String sourceId) async {
    NewsResponse newsResponse = await HiveService.getNewsResponse();
    return newsResponse;
  }

  @override
  Future<SourcesResponse> getSources(String catId) async {
    SourcesResponse sourcesResponse = await HiveService.getSourceResponse();
    return sourcesResponse;
  }
}
