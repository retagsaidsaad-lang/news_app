import 'package:flutter/cupertino.dart';
import 'package:news/utiles/app_colors.dart';
import 'package:news/utiles/app_styles.dart';
import 'package:news/utiles/size_utiles.dart';

class DrawerItem extends StatelessWidget {
  final IconData iconName ;
  final String text ;
  const DrawerItem({super.key , required this.iconName , required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(
        horizontal: context.width*0.04
      ),
      child: Row(
        spacing: context.width*0.04,
        children: [
          Icon(iconName, color: AppColors.whiteColor, size: 30,),
          Text(text ,
            style: AppStyles.bold20White,
          )
        ],
      ),
    );
  }
}
