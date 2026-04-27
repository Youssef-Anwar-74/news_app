import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/home/category_details/cubit/source_state.dart';
import 'package:news_app/home/category_details/cubit/source_view_model.dart';
import 'package:news_app/home/category_fragment/category.dart';
import 'package:news_app/home/sources/source_widget.dart';
import 'package:news_app/home/widget/main_error_widget.dart';
import 'package:news_app/home/widget/main_loading_widget.dart';

class CategoryDetails extends StatefulWidget {
  final Category category;

  const CategoryDetails({super.key, required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  SourceViewModel viewModel = SourceViewModel();

  @override
  void initState() {
    super.initState();
    viewModel.getSources(widget.category.id);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SourceViewModel>(
      create: (context) => viewModel,
      child: BlocBuilder<SourceViewModel, SourceState>(
        builder: (context, state) {
          if (state is SourceLoadingState) {
            return MainLoadingWidget();
          } else if (state is SourceErrorState) {
            return MainErrorWidget(
                errorMessage: state.errorMessage,
                onPressed: () {
                  viewModel.getSources(widget.category.id);
                });
          } else if (state is SourceSuccessState) {
            return SourceWidget(sourcesList: state.sourcesList);
          }
          return Container(); // unreachable
        },
      ),
    );
  }
}
