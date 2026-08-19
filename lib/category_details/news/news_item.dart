import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news/category_details/widget/main_loading_widget.dart';
import 'package:news/category_details/widget/news_bottom_sheet.dart';
import 'package:news/model/Articles.dart';
import 'package:news/utiles/app_colors.dart';

import '../../utiles/size_utiles.dart';

class NewsItem extends StatelessWidget {
  final Articles news ;
   NewsItem({super.key ,  required this.news });
  DateTime? newDate ;

  @override
  Widget build(BuildContext context) {
    var height = context.height ;
    var width = context.width ;
    return InkWell(
      onTap: () {
       showModalBottomSheet(
           context: context,
           isScrollControlled: true,
           backgroundColor: AppColors.transparentColor,
           builder: (context) => NewsBottomSheet(news: news),
       );
      },
      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: width*0.04
        ),
        padding: EdgeInsets.symmetric(
          horizontal: width*0.02,
          vertical: height*0.02
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).splashColor ,
            width: 2
          ),
        ) ,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: height*0.02,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: news.urlToImage ?? '',
                placeholder: (context, url) => MainLoadingWidget(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            Text(news.title ?? '' ,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text('By : ${news.author}' ,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
                Text(DateFormat('dd/MMM/yyyy').format
                  ( DateTime.parse(news.publishedAt ?? '')),
                  style: Theme.of(context).textTheme.labelSmall,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
