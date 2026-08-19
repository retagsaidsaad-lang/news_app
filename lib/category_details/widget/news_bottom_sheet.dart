import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/model/Articles.dart';
import 'package:news/utiles/app_colors.dart';
import 'package:news/utiles/app_styles.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../providers/theme_provider.dart';
import '../../utiles/size_utiles.dart';

class NewsBottomSheet extends StatelessWidget {
  final Articles news ;
  const NewsBottomSheet({super.key , required this.news});


  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    var height = context.height ;
    var width = context.width ;
    return Container(
        padding: EdgeInsets.symmetric(
          horizontal: width*0.04 ,
          vertical: height*0.02
            ),
        margin:  EdgeInsets.symmetric(
          horizontal: width*0.02,
          vertical: height*0.02
        ),
        decoration: BoxDecoration(
          color:  themeProvider.isDarkMode ? AppColors.whiteColor : AppColors.blackColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: SingleChildScrollView(
          child: Column(
            spacing: height*0.02,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(news.urlToImage ?? ''  ),
              ),
              Text(news.content ?? '' ,
                  style: themeProvider.isDarkMode ? AppStyles.medium14Black : AppStyles.medium14White,
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    padding:  EdgeInsets.symmetric(
                        vertical: height*0.02),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                    onPressed: () async{
                      Navigator.pop(context);
                        if (news.url != null && news.url!.isNotEmpty) {
                          final Uri url = Uri.parse(news.url!);
                          if (await canLaunchUrl(url)){
                            await launchUrl(url ,
                              mode: LaunchMode.inAppWebView
                            );
                          }
                       {
                      debugPrint('Could not launch $url');
                          }
                        }
                        },
                  child: Text(
                    'view_full_article'.tr(),
                    style: Theme.of(context).textTheme.labelLarge
                  ),
                ),
              ),
          
            ],
          ),
        )
    );
  }
}
