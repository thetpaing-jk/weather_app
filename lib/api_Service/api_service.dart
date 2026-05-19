import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/modal/current_weather_modal.dart';
class _Api{
  static Future<List<Map<String,dynamic>>> _getData({required String uri}) async{
    final List<Map<String,dynamic>> weatheData = [];
    var url = Uri.parse(uri);
    http.Response _result = await http.post(url);
    weatheData.add(jsonDecode(_result.body));
    return weatheData;
  }
}
class ApiService{
  // static Future<Map<String,dynamic>> currentWeather1({required String cityName}) async{
  //   List<Map<String,dynamic>> cWeather = await _Api._getData(uri: "https://api.weatherapi.com/v1/current.json?key=dd7c48e347504483a16204633222806&q=Yangon&aqi=yes");
  //   print(cWeather);
  //   return cWeather[0];
  // }
  static Future<CurrentWeatherModal> currentWeather({required String cityName}) async{
    final apiKey = dotenv.env['WEATHER_API_KEY'];
    if(apiKey == null || apiKey.isEmpty){
      throw Exception('Missing WEATHER_API_KEY in .env file');
    }
    List<Map<String,dynamic>> cWeather = await _Api._getData(uri: "https://api.weatherapi.com/v1/current.json?key=$apiKey&q=$cityName&aqi=yes");
    return CurrentWeatherModal.fromjson(cWeather[0]) ;
  }
}