import 'package:flutter/material.dart';
import 'package:news_app/home/category_fragment/category.dart';
import 'package:news_app/utils/app_colors.dart';
import 'package:news_app/utils/app_styles.dart';

class CategoryItem extends StatelessWidget {
  final Category category;
  final int index;
  final List<String> categories = [
    "General",
    "Business",
    "Sports",
    "Health",
    "Entertainment",
    "Technology",
    "Science"
  ];

  CategoryItem({super.key, required this.category, required this.index});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Stack(
      alignment:
          (index % 2 == 0) ? Alignment.bottomRight : Alignment.bottomLeft,
      children: [
        ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(category.image)),
        Positioned(
            top: height * 0.04,
            right: (index % 2 == 0) ? width * 0.05 : null,
            left: (index % 2 == 0) ? null : width * 0.05,
            child: Text(
              categories[index],
              style: AppStyles.bold38Black,
            )),
        Container(
          margin: EdgeInsets.symmetric(
              horizontal: width * 0.02, vertical: height * 0.02),
          padding: EdgeInsetsDirectional.only(
              start: (index % 2 == 0) ? width * 0.04 : 0,
              end: (index % 2 == 0) ? 0 : width * 0.04),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(84),
              color: AppColors.greyColor),
          child: Row(
            spacing: width * 0.04,
            mainAxisSize: MainAxisSize.min,
            textDirection:
                (index % 2 == 0) ? TextDirection.ltr : TextDirection.rtl,
            children: [
              Text(
                "View All",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              CircleAvatar(
                backgroundColor: Theme.of(context).primaryColor,
                radius: 30,
                child: Icon(
                  (index % 2 == 0)
                      ? Icons.arrow_forward_ios_outlined
                      : Icons.arrow_back_ios,
                  color: Theme.of(context).splashColor,
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
