import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/providers/theme_provider.dart';
import 'package:news/utiles/app_colors.dart';
import 'package:news/utiles/app_styles.dart';
import 'package:news/utiles/size_utiles.dart';
import 'package:provider/provider.dart';
import 'build_dropDown.dart';
import 'divider_item.dart';
import 'drawer_item.dart';

class DrawerWidget extends StatefulWidget {
  final VoidCallback onDrawerClick ;
  const DrawerWidget({super.key , required this.onDrawerClick});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  String selectedTheme = 'Dark' ;
  String selectedLanguage = 'English' ;
  @override
  Widget build(BuildContext context) {
    var height = context.height ;
    var themeProvider = Provider.of<ThemeProvider>(context);
    return Column(
      spacing: height*0.02,
      children: [
        Container(
          alignment: Alignment.center,
          height: height*0.18,
          color: AppColors.whiteColor,
          child: Text('app_title'.tr(),
          style: AppStyles.bold24Black,),
        ),
        InkWell(
          onTap: () {
            widget.onDrawerClick();
          },
          child: DrawerItem(iconName:Icons.home_outlined,
              text: 'go_to_home'.tr()
          ),
        ),
        DividerItem(),
        DrawerItem(iconName:Icons.format_paint_outlined,
            text: 'theme'.tr()
        ),
        BuildDropdown(
            value: themeProvider.isDarkMode ? 'dark'.tr() : 'light'.tr(),
            items: ['dark'.tr() , 'light'.tr()],
            onChanged: (newValue) {
              if(newValue != null){
                if(newValue == 'Dark'){
                  themeProvider.changeTheme(ThemeMode.dark);
                }else {
                  themeProvider.changeTheme(ThemeMode.light);
                }
              }
              setState(() {
                selectedTheme = newValue! ;
              });
            }
        ),
        DividerItem(),
        DrawerItem(iconName:Icons.public_outlined,
            text: 'language'.tr()
        ),
        BuildDropdown(
            value: context.locale.languageCode == 'ar' ? 'Arabic'.tr() : 'English'.tr(),
            items: ['English'.tr() , 'Arabic'.tr()],
            onChanged: (newValue ) {
              if(newValue != null){
                if(newValue == 'Arabic'){
                  context.setLocale(Locale('ar'));
                }else {
                  context.setLocale(Locale('en'));
                }
              }
              setState(() {
                selectedLanguage = newValue! ;
              });

            }
        ),
      ],
    );
  }
}
