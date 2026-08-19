import 'package:flutter/material.dart';
import 'package:news/category_details/news/news_widget.dart';
import 'package:news/category_details/sources/source_tab.dart';
import 'package:news/model/source.dart';
import 'package:news/utiles/app_colors.dart';
import 'package:news/utiles/size_utiles.dart';

class SourceWidget extends StatefulWidget {
   final List<Source> sourcesList ;

  const SourceWidget({super.key , required this.sourcesList});

  @override
  State<SourceWidget> createState() => _SourceWidgetState();
}

class _SourceWidgetState extends State<SourceWidget> {
   int selectedIndex = 0 ;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length:widget.sourcesList.length
        , child: Column(
      spacing: context.height*0.02,
      children: [
        TabBar(
          isScrollable: true,
            onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
            },
            tabAlignment: TabAlignment.start,
            indicatorColor: Theme.of(context).splashColor,
            dividerColor: AppColors.transparentColor,
            tabs: widget.sourcesList.map((source) {
              return SourceTab(
                  source: source, 
                  isSelected: selectedIndex == widget.sourcesList.indexOf(source)
              );
            }
            ).toList()
        ),
        Expanded(child: NewsWidget(
          key: ValueKey(widget.sourcesList[selectedIndex].id),
            source: widget.sourcesList[selectedIndex]))
      ],
    )
    );
  }
}
