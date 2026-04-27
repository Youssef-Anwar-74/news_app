// todo: view model => State Management
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/api/model/sources/source.dart';
import 'package:news_app/data/repository/sources/data_sources/remote/impl/source_remote_data_source_impl.dart';
import 'package:news_app/data/repository/sources/data_sources/remote/source_remote_data_source.dart';
import 'package:news_app/data/repository/sources/repository/impl/source_repository_impl.dart';
import 'package:news_app/data/repository/sources/repository/source_repository.dart';
import 'package:news_app/home/category_details/cubit/source_state.dart';

class SourceViewModel extends Cubit<SourceState> {
  late SourceRepository sourceRepository;
  late SourceRemoteDataSource remoteDataSource;
  late ApiManager apiManager;
  SourceViewModel():super(SourceLoadingState()){
    apiManager = ApiManager();
    remoteDataSource = SourceRemoteDataSourceImpl(apiManager: apiManager);
    sourceRepository = SourceRepositoryImpl(remoteDataSource: remoteDataSource);
  }

  //todo: hold data - handle logic
  List<Source>? sourcesList;
  String? errorMessage;


  void getSources(String categoryId)async{
    try{
      // todo: state => Loading
      emit(SourceLoadingState());
      var response = await sourceRepository.getSources(categoryId);
      if(response.status == "error"){
        // todo: server => response => error
        // todo: state => error
        emit(SourceErrorState(errorMessage: response.message!));
      }
      if(response.status == "ok"){
        // todo: server => response => success
        // todo: state => success
        emit(SourceSuccessState(sourcesList: response.sources!));
      }
    }catch(e){
      // todo: state => error
      emit(SourceErrorState(errorMessage: e.toString()));
    }
  }

}