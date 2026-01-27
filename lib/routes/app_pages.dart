import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:news_app_trpl_c/views/home_view.dart';
import 'package:news_app_trpl_c/routes/app_routes.dart';
import 'package:news_app_trpl_c/views/splash_view.dart';

class AppPages {
  AppPages._();

  // ignore: constant_identifier_names
  static const Initial = Routes.SPLASH;

  static final routes = [
    GetPage(name: Routes.SPLASH, page: () => const SplashView()),
    GetPage(name: Routes.HOME, page: ()  =>  HomeView()), // Error here!
  ];
}

