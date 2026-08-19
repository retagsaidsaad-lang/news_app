import 'package:flutter/material.dart';
import 'package:news/utiles/app_colors.dart';
import 'package:news/utiles/app_styles.dart';
import 'package:news/utiles/size_utiles.dart';

class BuildDropdown extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?>  onChanged;
  const BuildDropdown({super.key , required this.value ,
    required this.items , required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal:  context.width*0.04
      ),
      padding:  EdgeInsets.symmetric(
          horizontal: context.width*0.04,
          vertical: context.height*0.01
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color: AppColors.whiteColor,
            width: 2
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          alignment: AlignmentDirectional.centerStart,
          dropdownColor: AppColors.blackColor,
          icon:  Icon(Icons.arrow_drop_down, color: AppColors.whiteColor),
          style:  AppStyles.medium16White,
          onChanged: onChanged,
          items: items.map<DropdownMenuItem<String>>((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
        ),
      ),

    );
  }
}
