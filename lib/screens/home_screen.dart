import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/category_details/category_details.dart';
import 'package:news/category_details/widget/build_search_results.dart';
import 'package:news/model/category.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';
import '../utiles/app_colors.dart';
import '../utiles/size_utiles.dart';
import 'category_fragment/category_fragment.dart';
import 'drawer/drawer_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSearching = false ;
  TextEditingController searchController = TextEditingController();
  String searchQuery = '' ;
  Category? categoryModel ;
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    var height = context.height ;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        title: isSearching ?
            Container(
              height: height*0.053,
              decoration: BoxDecoration(
                color: AppColors.transparentColor,
                borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: themeProvider.isDarkMode ? AppColors.whiteColor : AppColors.blackColor ,
                      width: 2
                  ),
              ),
              child: TextField(
                controller:  searchController,
                autofocus: true,
                style: Theme.of(context).textTheme.headlineLarge,
                cursorColor: AppColors.blackColor,
                onSubmitted: (text){
                  setState(() {
                    searchQuery = text ;
                  });
                },
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'search'.tr(),
                  hintStyle: Theme.of(context).textTheme.headlineLarge,
                  prefixIcon: Icon(Icons.search ,
                    color: themeProvider.isDarkMode ? AppColors.whiteColor : AppColors.blackColor
                  ),
                  suffixIcon: IconButton(onPressed: () {
                    setState(() {
                      if(searchController.text.isNotEmpty){
                        searchController.clear();
                        searchQuery = '' ;
                      }else{
                        isSearching = false ;
                      }
                    });
                  },
                      icon: Icon(Icons.close
                        , color: themeProvider.isDarkMode ? AppColors.whiteColor : AppColors.blackColor
                      ),
                  ),
                ),
              ),
            )
         : Text( selectedCategory == null ?
       'home'.tr(): selectedCategory!.title ,
        style: Theme.of(context).textTheme.headlineLarge,),
        actions: isSearching ? []
            : [
          IconButton(onPressed: () {
            setState(() {
              isSearching = true ;
            });
          },
              icon: Icon(Icons.search ,
                color: themeProvider.isDarkMode ? AppColors.whiteColor : AppColors.blackColor,
              )
          )
        ],
      ),
      drawer: isSearching? null : Drawer(
        backgroundColor: AppColors.blackColor,
        child: DrawerWidget(onDrawerClick: onDrawerItemClick,),
      ),
      body: isSearching?
          BuildSearchResults(searchQuery: searchQuery) :
      (selectedCategory == null ?
      CategoryFragment(onCategoryItemClick: onCategoryItemClick,)
      : CategoryDetails(category: selectedCategory! ,)),
    );
  }

  Category? selectedCategory ;

  void onCategoryItemClick(Category newCategory){
    selectedCategory = newCategory ;
    setState(() {

    });
  }
  void onDrawerItemClick (){
    selectedCategory = null ;
    Navigator.pop(context);
    setState(() {

    });
  }
}
