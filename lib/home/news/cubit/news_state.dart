import 'package:news_app/model/news_reponse.dart';

abstract class NewsStates {}
class NewsLoadingState extends NewsStates {}
class NewsErrorState extends NewsStates {
  String errorMessage;
  NewsErrorState({required this.errorMessage});
}
class NewsSuccessState extends NewsStates {
  List<News> newList;
  NewsSuccessState({required this.newList});
}