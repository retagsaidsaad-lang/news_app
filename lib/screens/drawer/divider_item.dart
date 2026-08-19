import 'package:flutter/material.dart';
import 'package:news/utiles/app_colors.dart';
import 'package:news/utiles/size_utiles.dart';

class DividerItem extends StatelessWidget {
  const DividerItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: AppColors.whiteColor,
      thickness: 2,
      indent: context.width*0.06,
      endIndent: context.width*0.06,
    );
  }
}
