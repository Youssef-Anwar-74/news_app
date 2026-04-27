import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/api/api_constants.dart';
import 'package:news_app/api/end_points.dart';
import 'package:news_app/model/news_reponse.dart';
import 'package:news_app/model/source_response.dart';
class ApiManager {
  /*
  https://newsapi.org/v2/top-headlines/sources?apiKey=bd0ae74e79844a72ba093b43f6dbfb7e
   */
   Future<SourceResponse> getSources({required String categoryId})async{
    Uri url = Uri.https(ApiConstants.baseUrl , EndPoints.sourceApi ,
    {
      "apiKey" : ApiConstants.apiKey,
      "category" : categoryId
    }
    );
    try {
      var response = await http.get(url);
      var responseBody = response.body;

      /// String
      /// String => json
      var json = jsonDecode(responseBody);

      /// json
      /// json => object
      //return SourceResponse.fromJson(jsonDecode(response.body));
      return SourceResponse.fromJson(json);
    }catch(e){
      rethrow;
    }
    /// todo : throw , rethrow
  }

  // https://newsapi.org/v2/everything?q=apple&from=2026-02-08&to=2026-02-08&sortBy=popularity&apiKey=bd0ae74e79844a72ba093b43f6dbfb7e

   Future<NewsReponse> getNewsBySourceId(String sourceId)async{
    Uri url = Uri.http(ApiConstants.baseUrl , EndPoints.newsApi ,
      {
        "apiKey" : ApiConstants.apiKey ,
        "sources" : sourceId
      }
    );
    try{
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return NewsReponse.fromJson(json);
    } catch (e){
      rethrow;
    }
  }
}