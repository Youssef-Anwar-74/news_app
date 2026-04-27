import 'package:news_app/api/api_manager.dart';
import 'package:news_app/data/repository/news/data_sources/remote/news_remote_data_source.dart';
import 'package:news_app/model/news_reponse.dart';

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  ApiManager apiManager;
  NewsRemoteDataSourceImpl({required this.apiManager});
  @override
  Future<NewsReponse> getNewsBySourceId(String sourceId) async {
    var newsResponse = await apiManager.getNewsBySourceId(sourceId);
    return newsResponse;
  }
}
