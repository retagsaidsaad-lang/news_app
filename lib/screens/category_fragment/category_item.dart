import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/providers/theme_provider.dart';
import 'package:news/utiles/app_colors.dart';
import 'package:provider/provider.dart';
import '../../model/category.dart';
import '../../utiles/size_utiles.dart';

class CategoryItem extends StatelessWidget {
  final Category category;

  final int index;

  const CategoryItem({super.key, required this.category, required this.index});

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    var isEven = (index % 2 == 0);
    bool isArabic = context.locale.languageCode == 'ar';
    AlignmentGeometry imageAlignment = isEven
        ? (isArabic ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart)
        : (isArabic ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd);
    IconData arrowIcon = isEven
        ? (isArabic ? Icons.arrow_back_ios_new_outlined : Icons.arrow_forward_ios_outlined)
        : (isArabic ? Icons.arrow_forward_ios_outlined : Icons.arrow_back_ios_new_outlined);
    var themeProvider = Provider.of<ThemeProvider>(context);
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.symmetric(
            horizontal: width * 0.02,
            vertical: width * 0.02,
          ),
          width: double.infinity,
          height: height * 0.23,
          decoration: BoxDecoration(
            color: themeProvider.isDarkMode
                ? AppColors.whiteColor
                : AppColors.blackColor,
            borderRadius: BorderRadius.circular(24),
            image: DecorationImage(
              image: AssetImage(category.image),
              alignment: imageAlignment,
            ),
          ),
        ),
        PositionedDirectional(
          top: height * 0.04,
          start: isArabic ? (isEven ? width * 0.2 : width*0.6) :
          (isEven ? width*0.4 : width*0.1),
          child: Text(
            category.title.tr(),
            textAlign: isEven ? TextAlign.start : TextAlign.end,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: themeProvider.isDarkMode
                  ? AppColors.blackColor
                  : AppColors.whiteColor,
              fontWeight: FontWeight.bold,
              fontSize: 26,
            ),
          ),
        ),
        PositionedDirectional(
          bottom: height * 0.03,
          start: isArabic ? (isEven ? width * 0.1 : width*0.4) :
          (isEven ? width*0.4 : width*0.1),
          child: Align(
            alignment: isEven ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
            child: Container(
              padding:  EdgeInsetsDirectional.only(
                start: isArabic ? (isEven ? width * 0.04 :0) :
                (isEven ? width*0.03 : 0),
                end: isArabic ? (isEven ? 0 :width*0.04) :
                (isEven ? 0 : width*0.03),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: AppColors.greyColor,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: isEven
                    ? [
                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      'view_all'.tr(),
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Theme.of(context).primaryColor,
                    child: Icon(
                       Icons.arrow_forward_ios_outlined,
                      size: 20,
                      color: themeProvider.isDarkMode
                          ? AppColors.whiteColor
                          : AppColors.blackColor,
                    ),
                  ),
                ]
                    : [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Theme.of(context).primaryColor,
                    child: Icon(
                      Icons.arrow_back_ios_new_outlined,
                      size: 20,
                      color: themeProvider.isDarkMode
                          ? AppColors.whiteColor
                          : AppColors.blackColor,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      'view_all'.tr(),
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
