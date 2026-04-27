import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/data/repository/news/repository/news_repository.dart';
import 'package:news_app/home/news/cubit/news_state.dart';

class NewsViewModel extends Cubit<NewsStates> {
  NewsRepository newsRepository;
  NewsViewModel({required this.newsRepository}) : super(NewsLoadingState());

  void getNewsBySourceId(String sourceId) async {
    try {
      emit(NewsLoadingState());
      var response = await newsRepository.getNewsBySourceId(sourceId);
      if (response.status == "error") {
        emit(NewsErrorState(errorMessage: response.message ?? "Unknown Error"));
      } else if (response.status == "ok") {
        emit(NewsSuccessState(newList: response.articles ?? []));
      }
    } catch (e) {
      emit(NewsErrorState(errorMessage: e.toString()));
    }
  }
}
