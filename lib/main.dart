import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:news/providers/theme_provider.dart';
import 'package:news/screens/home_screen.dart';
import 'package:news/utiles/app_routes.dart';
import 'package:news/utiles/app_theme.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    MultiProvider(
        providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ],
  child: EasyLocalization(
  supportedLocales: [Locale('en'), Locale('ar')],
  path: 'assets/translations',
  child: MyApp()
  ),)

  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
       debugShowCheckedModeBanner: false,
       initialRoute: AppRoutes.homeScreenRouteName,
       routes: {
         AppRoutes.homeScreenRouteName : (context) => HomeScreen(),
       },
       theme: AppTheme.lightTheme,
       darkTheme: AppTheme.darkTheme,
       themeMode: themeProvider.themeMode,
    );
  }
}
