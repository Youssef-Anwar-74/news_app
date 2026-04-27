import 'package:flutter/cupertino.dart';
import 'package:news_app/data/repository/news/repository/news_repository.dart';
import '../../model/news_reponse.dart';

class NewsViewModel extends ChangeNotifier {
  NewsRepository newsRepository;

  NewsViewModel({required this.newsRepository});

  // todo: hold data - handle logic
  List<News>? newsList;
  String? errorMessage;

  void getNewsBySourceId(String sourceId) async {
    newsList = null;
    errorMessage = null;
    notifyListeners();
    try {
      var response = await newsRepository.getNewsBySourceId(sourceId);
      if (response.status == "error") {
        errorMessage = response.message;
      } else {
        newsList = response.articles;
      }
    } catch (e) {
      errorMessage = e.toString();
    }
    notifyListeners();
  }
}
