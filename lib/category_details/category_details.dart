import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/api/api_manager.dart';
import 'package:news/category_details/sources/source_widget.dart';
import 'package:news/category_details/widget/main_error_widget.dart';
import 'package:news/category_details/widget/main_loading_widget.dart';
import 'package:news/model/category.dart';
import '../model/Source_response.dart';

class CategoryDetails extends StatefulWidget {
  final Category category ;
  const CategoryDetails({super.key , required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourceResponse>(
      future: ApiManager.getResource(widget.category.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return MainLoadingWidget();
        }
        if (snapshot.hasError) {
         return MainErrorWidget(
             errorMessage: "'error'.tr : ${snapshot.error}"
              , onPressed: () {
               ApiManager.getResource(widget.category.id);
               setState(() {

               });
         }
          );
        }
        if (snapshot.data == null || snapshot.data?.status != 'ok') {
          return MainErrorWidget(
              errorMessage: snapshot.data?.message ?? 'wrong'.tr(),
              onPressed: () {
                ApiManager.getResource(widget.category.id);
                setState(() {

                });
              },
          );
        }
        var sourcesList = snapshot.data?.sources ?? [];
        return sourcesList.isEmpty ?
        Center(child: Text('no_sources'.tr() ,
          style: Theme.of(context).textTheme.labelMedium,
        ),
        ) :
          SourceWidget(sourcesList: sourcesList);
      },
    );
  }
}
