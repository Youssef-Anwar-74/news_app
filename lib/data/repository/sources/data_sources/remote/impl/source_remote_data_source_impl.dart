import 'package:news_app/api/api_manager.dart';
import 'package:news_app/data/repository/sources/data_sources/remote/source_remote_data_source.dart';
import 'package:news_app/model/source_response.dart';

class SourceRemoteDataSourceImpl implements SourceRemoteDataSource {
  ApiManager apiManager;
  SourceRemoteDataSourceImpl({required this.apiManager});

  @override
  Future<SourceResponse> getSources(String categoryId) async {
    var sourceResponse = await apiManager.getSources(categoryId: categoryId);
    return sourceResponse;
  }
}

// todo: dio
class SourceRemoteDataSourceImpl1 implements SourceRemoteDataSource {
  @override
  Future<SourceResponse> getSources(String categoryId) {
    // TODO: implement getSources
    throw UnimplementedError();
  }
}

// todo: retrofit
class SourceRemoteDataSourceImpl2 implements SourceRemoteDataSource {
  @override
  Future<SourceResponse> getSources(String categoryId) {
    // TODO: implement getSources
    throw UnimplementedError();
  }
}
