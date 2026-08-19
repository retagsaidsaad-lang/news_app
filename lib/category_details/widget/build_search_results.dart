import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/category_details/news/news_item.dart';
import 'package:news/category_details/widget/main_error_widget.dart';
import 'package:news/category_details/widget/main_loading_widget.dart';
import '../../api/api_manager.dart';
import '../../model/News_response.dart';
import '../../utiles/size_utiles.dart';

class BuildSearchResults extends StatelessWidget {
  final String searchQuery;

  const BuildSearchResults({
    super.key,
    required this.searchQuery,
  });

  @override
  Widget build(BuildContext context) {
    var height = context.height ;
    if (searchQuery.isEmpty) {
      return Center(
        child: Text(
          'search_news'.tr(),
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      );
    }

    return FutureBuilder<NewsResponse?>(
      future: ApiManager.searchNews(searchQuery),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return MainLoadingWidget();
        }
        if (snapshot.hasError) {
          return MainErrorWidget(
              errorMessage: 'news'.tr(),
              onPressed: (){}
          );
        }

        var articlesList = snapshot.data?.articles ?? [];

        if (articlesList.isEmpty) {
          return Center(
            child: Text(
              'news'.tr(),
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          );
        }
        return ListView.separated(
          itemCount: articlesList.length,
          separatorBuilder:  (context, index) {
            return SizedBox(height: height*0.03,);
          },
          itemBuilder: (context, index) {
            return NewsItem(news: articlesList[index]);
          },
        );
      },
    );
  }
}
