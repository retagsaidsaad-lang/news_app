import 'package:flutter/cupertino.dart';
import '../utiles/app_assets.dart';

class Category {
  String id ;
  String image ;
  String title ;

  Category({required this.id , required this.image , required this.title});

  static List<Category> getCategoryList({ required bool isDark , required BuildContext context}) {

    return [
      Category(
          id: 'general',
          image:  AppAssets.generalImage  ,
          title: 'general'),
      Category(
          id: 'business',
          image:  AppAssets.businessImage ,
          title: 'business'),
      Category(
          id: 'sports',
          image: AppAssets.sportImage,
          title: 'sports'),
      Category(
          id: 'technology',
          image:  AppAssets.technologyImage,
          title: 'technology'),
      Category(
          id: 'entertainment',
          image:  AppAssets.entertainmentImage,
          title: 'entertainment'),
      Category(
          id: 'health',
          image:  AppAssets.healthImage,
          title: 'health'),
      Category(
          id: 'science',
          image:  AppAssets.scienceImage,
          title: 'science'),

    ];
  }
}