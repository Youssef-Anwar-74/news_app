import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/api/api_constants.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/api/dio_api_manager.dart';
import 'package:news_app/api/retrofit_services.dart';
import 'package:news_app/home/category_details/source_view_model.dart';
import 'package:news_app/home/category_fragment/category.dart';
import 'package:news_app/home/sources/source_widget.dart';
import 'package:news_app/home/widget/main_error_widget.dart';
import 'package:news_app/home/widget/main_loading_widget.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_styles.dart';
import 'package:provider/provider.dart';

class CategoryDetails extends StatefulWidget {
  final Category category;

  const CategoryDetails({super.key, required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  final SourceViewModel viewModel = SourceViewModel();

  @override
  void initState() {
    super.initState();
    viewModel.getSources(widget.category.id);
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => viewModel,
      child: Consumer<SourceViewModel>(
        builder: (context, viewModel, child) {

          if (viewModel.isLoading) {
            return const MainLoadingWidget();
          }

          if (viewModel.errorMessage != null) {
            return MainErrorWidget(
              errorMessage: viewModel.errorMessage!,
              onPressed: () {
                viewModel.getSources(widget.category.id);
              },
            );
          }

          return SourceWidget(
            sourcesList: viewModel.sourcesList,
          );
        },
      ),
    );
  }
}