import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_c15_friday/core/api_manager.dart';
import 'package:news_c15_friday/core/constants.dart';
import 'package:news_c15_friday/core/end_points.dart';
import 'package:news_c15_friday/models/NewsResponse.dart';
import 'package:news_c15_friday/models/source_model.dart';
import 'package:news_c15_friday/repository/home_repo.dart';
import 'package:news_c15_friday/screens/bloc/states.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeRepo repo;

  HomeCubit(this.repo) : super(HomeInitState());
  SourcesResponse? sourcesResponse;
  NewsResponse? newsResponse;
  int currentIndex = 0;

  static HomeCubit get(context) => BlocProvider.of<HomeCubit>(context);

  selectSource(int index) {
    currentIndex = index;
    emit(SelectSourceState());
    getNews(sourcesResponse?.sources?[currentIndex].id ?? "");
  }

  void getSources(String catId) async {
    try {
      emit(GetSourcesLoadingState());

      var result = await repo.getSources(catId);

      sourcesResponse = result;

      print(result);
      emit(GetSourcesSuccessState());
      getNews(sourcesResponse?.sources?[currentIndex].id ?? "");
    } catch (e) {
      emit(GetSourcesErrorState());
    }
  }

  void getNews(String sourceId) async {
    try {
      emit(GetNewsLoadingState());

      var data = await repo.getNews(sourceId);
      newsResponse = data;
      emit(GetNewsSuccessState());
    } catch (e) {
      emit(GetNewsErrorState());
    }
  }
}
