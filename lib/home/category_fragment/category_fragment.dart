import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/home/category_fragment/category.dart';
import 'package:news_app/home/category_fragment/category_item.dart';

typedef OnCategoryItemClick = void Function(Category);

class CategoryFragment extends StatelessWidget {
  OnCategoryItemClick onCategoryItemClick;
   CategoryFragment({super.key , required this.onCategoryItemClick});
  List<Category>categoriesList = [

  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    categoriesList = Category.getCategoriesList(true);
    return Padding(
      padding:  EdgeInsets.symmetric(
        horizontal: width * 0.025
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: height * 0.02,
          children: [
            Text(
              "Welcome Back\nHere is Some News For You" ,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            ListView.separated(
              shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context , index){
                  return InkWell(
                    onTap: (){
                      // todo : calling call back function
                      onCategoryItemClick(categoriesList[index]);
                    },
                      child: CategoryItem(category: categoriesList[index], index: index,));
                },
                separatorBuilder: (context , index){
                  return SizedBox(height: height * 0.02,);
                },
                itemCount: categoriesList.length
            )
          ],
        ),
      ),
    );
  }
}
