import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/data/repository/news/data_sources/remote/impl/news_remote_data_source_impl.dart';
import 'package:news_app/data/repository/news/repository/impl/news_repository_impl.dart';
import 'package:news_app/home/news/cubit/news_state.dart';
import 'package:news_app/home/news/cubit/news_view_model.dart';
import 'package:news_app/home/widget/main_error_widget.dart';
import 'package:news_app/home/widget/main_loading_widget.dart';
import '../../api/model/sources/source.dart';
import 'news_item.dart';

class NewsWidget extends StatefulWidget {
  final Source source;
  const NewsWidget({super.key, required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  late NewsViewModel viewModel;

  @override
  void initState() {
    super.initState();
    var apiManager = ApiManager();
    var remoteDataSource = NewsRemoteDataSourceImpl(apiManager: apiManager);
    var repository = NewsRepositoryImpl(remoteDataSource: remoteDataSource);
    viewModel = NewsViewModel(newsRepository: repository);
    viewModel.getNewsBySourceId(widget.source.id ?? "");
  }

  @override
  void didUpdateWidget(NewsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.source.id != widget.source.id) {
      viewModel.getNewsBySourceId(widget.source.id ?? "");
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewsViewModel, NewsStates>(
        bloc: viewModel,
        builder: (context, state) {
          if (state is NewsErrorState) {
            return MainErrorWidget(
                errorMessage: state.errorMessage,
                onPressed: () {
                  viewModel.getNewsBySourceId(widget.source.id ?? "");
                });
          } else if (state is NewsSuccessState) {
            if (state.newList.isEmpty) {
              return Center(
                child: Text(
                  "No News Found",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              );
            }
            return ListView.builder(
              itemBuilder: (context, index) {
                return NewsItem(news: state.newList[index]);
              },
              itemCount: state.newList.length,
            );
          } else {
            return const MainLoadingWidget();
          }
        });
  }
}
