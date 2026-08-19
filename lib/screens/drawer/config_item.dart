import 'package:flutter/cupertino.dart';
import 'package:news/utiles/app_colors.dart';
import 'package:news/utiles/app_styles.dart';
import 'build_dropDown.dart';

class ConfigItem extends StatelessWidget {
  final String text ;
  final ValueChanged<String?> onChanged;
  final List<String> items;
  const ConfigItem({super.key , required this.text , required this.onChanged, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.whiteColor,
          width: 2
        )
      ),
      child: Row(
        children: [
          Text(text ,
            style: AppStyles.medium20White,
          ),
          BuildDropdown(
              value: text,
              items: items,
              onChanged: onChanged
          ),
        ],
      ),
    );
  }
}
