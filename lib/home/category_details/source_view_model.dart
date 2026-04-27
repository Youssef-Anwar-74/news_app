import 'package:flutter/cupertino.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/api/model/sources/source.dart';

class SourceViewModel extends ChangeNotifier {
  final ApiManager apiManager = ApiManager();

  List<Source> sourcesList = [];
  String? errorMessage;
  bool isLoading = false;

  Future<void> getSources(String categoryId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      var response = await apiManager.getSources(categoryId: categoryId);

      if (response.status != "ok") {
        errorMessage = response.message;
      } else {
        sourcesList = response.sources ?? [];
      }
    } catch (e) {
      errorMessage = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}
