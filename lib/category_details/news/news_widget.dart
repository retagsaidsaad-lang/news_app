import 'dart:ui' as ui;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/category_details/news/news_item.dart';
import 'package:news/model/Articles.dart';
import 'package:news/model/source.dart';
import 'package:news/utiles/app_colors.dart';
import 'package:news/utiles/size_utiles.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../widget/main_error_widget.dart';
import '../widget/main_loading_widget.dart';

class NewsWidget extends StatefulWidget {
  final Source source ;
  const NewsWidget({super.key , required this.source });

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  int currentPage = 1;
  int totalResults = 0;
  final int pageSize = 10;

  bool isLoading = false;
  String? errorMessage;
  List<Articles> newsList = [];

  @override
  void initState() {
    super.initState();
    _fetchNews(currentPage);
  }

  Future<void> _fetchNews(int page) async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await ApiManager.getNewsBySourceId(
        widget.source.id ?? '',
        page: page,
        pageSize: pageSize,
      );

      if (response.status == 'ok') {
        setState(() {
          currentPage = page;
          newsList = response.articles ?? [];
          totalResults = response.totalResults ?? 0;
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
          errorMessage = response.message ?? 'wrong'.tr();
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = context.height ;
    var width = context.width ;
    var themeProvider = Provider.of<ThemeProvider>(context);
    if (isLoading) {
      return const MainLoadingWidget();
    }

    if (errorMessage != null) {
      return MainErrorWidget(
        errorMessage: errorMessage!,
        onPressed: () => _fetchNews(currentPage),
      );
    }

    if (newsList.isEmpty) {
      return Center(
        child: Text(
          'no_News'.tr(),
          style: Theme.of(context).textTheme.labelMedium,
        ),
      );
    }

    int totalPages = (totalResults / pageSize).ceil();

    return Directionality(
      textDirection: ui.TextDirection.ltr,
      child: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: newsList.length,
              separatorBuilder: (context, index) =>
                  SizedBox(height: context.height * 0.03),
              itemBuilder: (context, index) {
                return NewsItem(news: newsList[index]
                );
              },
            ),
          ),
          if (totalPages > 1)
            Padding(
              padding: EdgeInsetsDirectional.symmetric(
                  vertical: height*0.01,
                  horizontal: width*0.01
              ),
              child: Row(
                children: [
                  Expanded(
                    child : SizedBox(
                      height: height*0.04,
                      child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            shrinkWrap: true,
                            itemCount: totalPages,
                            itemBuilder: (context, index) {
                              int pageNum = index + 1;
                              bool isSelected = pageNum == currentPage;

                              return GestureDetector(
                                onTap: () {
                                  if (pageNum != currentPage) {
                                    _fetchNews(pageNum);
                                  }
                                },
                                child: AnimatedContainer(
                                  duration:  Duration(milliseconds: 200),
                                  margin:  EdgeInsets.symmetric(
                                      horizontal: width*0.01),
                                  width: width*0.08,
                                  height: height*0.02,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? (themeProvider.isDarkMode ? AppColors.whiteColor : AppColors.blackColor)
                                        : (themeProvider.isDarkMode ? AppColors.blackColor : AppColors.whiteColor),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: isSelected
                                          ? Theme.of(context).primaryColor
                                          : AppColors.greyColor,
                                      width: 1,
                                    ),
                                    boxShadow: isSelected
                                        ? [
                                      BoxShadow(
                                        color: Theme.of(context).primaryColor,
                                        blurRadius: 4,
                                        offset: Offset(0, 2),
                                      )
                                    ]
                                        : [],
                                  ),
                                  child: Center(
                                    child: Text(
                                      '$pageNum',
                                      style: TextStyle(
                                        color: isSelected
                                            ? (themeProvider.isDarkMode ? AppColors.blackColor : AppColors.whiteColor)
                                            : (themeProvider.isDarkMode ? AppColors.whiteColor : AppColors.blackColor),
                                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                    ),
      ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
