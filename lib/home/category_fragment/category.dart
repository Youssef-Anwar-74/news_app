import 'package:news_app/utils/app_assets.dart';

class Category {
  String id;
  String title;
  String image;

  Category({required this.id,
  required this.title , required this.image
  });

  static List<Category> getCategoriesList(bool isDark){
    return [
      Category(id: "general", title: "General",
          image: isDark? AppAssets.generalLightImage : AppAssets.generalDarkImage),
      Category(id: "business", title: "Business",
          image: isDark? AppAssets.businessLightImage : AppAssets.businessDarkImage),
      Category(id: "sports", title: "Sports",
          image: isDark? AppAssets.sportsLightImage : AppAssets.sportsDarkImage),
      Category(id: "health", title: "Health",
          image: isDark? AppAssets.healthLightImage : AppAssets.healthDarkImage),
      Category(id: "entertainment", title: "Entertainment",
          image: isDark? AppAssets.entertainmentLightImage : AppAssets.entertainmentDarkImage),
      Category(id: "technology", title: "Technology",
          image: isDark? AppAssets.technologyLightImage : AppAssets.technologyDarkImage),
      Category(id: "science", title: "Science",
          image: isDark? AppAssets.scienceLightImage : AppAssets.scienceDarkImage),
    ];
  }
}

