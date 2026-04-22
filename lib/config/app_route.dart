import 'package:get/get.dart';
import 'package:socail_media/view/auth/sigin_screen.dart';
import 'package:socail_media/view/auth/sigup_screen.dart';
import 'package:socail_media/view/home_screen.dart';
import 'package:socail_media/view/post_screen.dart';
import 'package:socail_media/view/profile_screen.dart';
import 'package:socail_media/view/search_screen.dart';

class AppRoute {
  static const String profile = '/profile';

  static const String search = '/search';
  static const String createPost = '/createPost';
  static const String post = '/post';
  static const String home = '/';
  static const String sigin = '/sigin';
  static const String sigup = '/sigup';
  static final routes = [
    GetPage(name: sigin, page: () => SiginScreen()),
    GetPage(name: sigup, page: () => SigupScreen()),
    GetPage(name: home, page: () => HomeScreen()),
    GetPage(name: post, page: () => PostScreen()),
    GetPage(name: search, page: () => SearchScreen()),
    GetPage(name: search, page: () => ProfileScreen()),
  ];
}
