import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/model/category.dart';
import 'package:news/screens/category_fragment/category_item.dart';
import 'package:news/utiles/size_utiles.dart';

typedef OnCategoryClick = void Function (Category);

class CategoryFragment extends StatelessWidget {
  final OnCategoryClick onCategoryItemClick ;
  const CategoryFragment({super.key  , required this.onCategoryItemClick});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width ;
    var categoriesList = Category.getCategoryList(isDark: true , context: context);
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: width*0.04
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: height*0.02,
          children: [
            Text('good_morning'.tr(),
              style: Theme.of(context).textTheme.titleLarge ,
            ),
            ListView.separated(
              shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        onCategoryItemClick(categoriesList[index]);
                      },
                      child: CategoryItem(category: categoriesList[index],
                        index: index,
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: height*0.02);
                  },
                  itemCount: categoriesList.length
              ),
          ],
        ),
      ),
    );
  }
}
