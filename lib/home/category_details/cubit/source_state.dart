import 'package:news_app/api/model/sources/source.dart';

abstract class SourceState {} /// Parent Class State

class SourceInitialState extends SourceState{}

class SourceLoadingState extends SourceState{}

class SourceErrorState extends SourceState{
  String errorMessage;
  SourceErrorState({required this.errorMessage});
}

class SourceSuccessState extends SourceState{
  List<Source>sourcesList;
  SourceSuccessState({required this.sourcesList});
}