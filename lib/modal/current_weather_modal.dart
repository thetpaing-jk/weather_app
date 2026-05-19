class CurrentWeatherModal {
  final String name;
  final String country;
  final String region;
  final dynamic temC;
  final dynamic temF;
  final bool day ;
  final String? localtime;
  final Map? condition;
  final double windMph;
  final double pressure;
  final double precip;
  CurrentWeatherModal(
      {required this.name,
      required this.country,
      required this.region,
      required this.temC,
      required this.temF,
      required this.day,
      this.condition,
      this.localtime,
      required this.windMph,
      required this.pressure,
      required this.precip,
      });
  
  factory CurrentWeatherModal.fromjson(Map<String,dynamic> data){
    return CurrentWeatherModal(name: data['location']['name'],
    country: data['location']['country'], 
    region: data['location']['region'],
    temC: data['current']['temp_c'],
    temF: data['current']['temp_f'],
    day: data['current']['is_day'] == 0 ? false : true,
    condition: data['current']['condition'],
    localtime: data['location']['localtime'],
    windMph : data['current']['wind_mph'],
    pressure: data['current']['pressure_mb'],
    precip: data['current']['precip_in'],
    );


  }
}
