import 'package:news_app/model/news_reponse.dart';

abstract class NewsRemoteDataSource {
  Future<NewsReponse> getNewsBySourceId(String sourceId);
}