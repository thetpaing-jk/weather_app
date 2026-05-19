import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:weather_app/pages/detail/views/detail_view.dart';
import 'package:weather_app/pages/home/views/home_view.dart';
import 'package:get/get.dart';
import 'package:weather_app/util/route.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  runApp( GetMaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute:RoutePages.home ,
    getPages: [
      GetPage(name: RoutePages.home, page: ()=> const HomeView()),
      GetPage(name: RoutePages.detail, page: ()=> const DetailView())
    ],
  ));
}
