import 'package:news_app/model/news_reponse.dart';

abstract class NewsRepository {
  Future<NewsReponse> getNewsBySourceId(String sourceId);
}