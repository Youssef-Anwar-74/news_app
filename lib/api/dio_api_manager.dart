import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:news_app/api/api_constants.dart';
import 'package:news_app/api/dio_interceptor.dart';
import 'package:news_app/api/end_points.dart';
import 'package:news_app/model/news_reponse.dart';
import 'package:news_app/model/source_response.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioApiManager {
   static final Dio dio = Dio(
     BaseOptions(
       baseUrl: "https://newsapi.org",
       // queryParameters: {
       //   "apiKey" : ApiConstants.apiKey,
       // },
       receiveTimeout: Duration(seconds: 10),
       connectTimeout: Duration(seconds: 10),
       // headers: {
       //   "X-Api-Key" : ApiConstants.apiKey
       // }

     )
   );


   DioApiManager(){
     dio.interceptors.add(DioInterceptor());
     dio.interceptors.add(PrettyDioLogger(
             requestHeader: true,
             requestBody: true,
             responseBody: true,
             responseHeader: false,
             error: true,
         )
     );
   }

  /*
  https://newsapi.org/v2/top-headlines/sources?apiKey=bd0ae74e79844a72ba093b43f6dbfb7e
   */

   static Future<SourceResponse> getSources({required String categoryId})async{
    try{
      var response = await dio.get( EndPoints.sourceApi ,
      queryParameters: {
        "category" : categoryId
      }
      );
      var json = response.data;
      return SourceResponse.fromJson(json);
    } catch (e){
      rethrow;
    }
  }

// https://newsapi.org/v2/everything?q=apple&from=2026-02-08&to=2026-02-08&sortBy=popularity&apiKey=bd0ae74e79844a72ba093b43f6dbfb7e

   static Future<NewsReponse> getNewsBySourceId({required String sourceId})async{
    try{
      var response = await dio.get(EndPoints.newsApi ,
      queryParameters: {
        "sources" : sourceId
      }
      );
      var json = response.data;
      return NewsReponse.fromJson(json);
    }catch(e){
      rethrow;
    }
  }
}