import 'package:flutter/material.dart';
import 'package:weather_app/api_Service/api_service.dart';
import 'package:weather_app/modal/current_weather_modal.dart';
import 'package:weather_app/widgets/seven_days_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final TextEditingController _cityController = TextEditingController(text: 'Yangon');
  late Future<CurrentWeatherModal> _weatherFuture;

  @override
  void initState() {
    super.initState();
    _weatherFuture = ApiService.currentWeather(cityName: _cityController.text);
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  void _searchCity() {
    final city = _cityController.text.trim();
    if (city.isEmpty) return;
    setState(() {
      _weatherFuture = ApiService.currentWeather(cityName: city);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20,),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _cityController,
                    decoration: const InputDecoration(
                      hintText: 'Enter city name',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _searchCity(),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _searchCity,
                  child: const Text('Search', style: 
                  TextStyle(
                    color: Colors.black,
                  ),),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: FutureBuilder<CurrentWeatherModal>(
                future: _weatherFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Text(
                        'Failed to load weather: ${snapshot.error}',
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  final weather = snapshot.data;
                  if (weather == null) {
                    return const Center(
                      child: Text('There is some problem with the data.'),
                    );
                  }

                  return ListView(
                    children: [
                      Center(
                        child: Text(
                          weather.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                            letterSpacing: 4,
                            color: Color.fromARGB(255, 105, 101, 101),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Center(
                        child: Text(
                          '${weather.temC}°C',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 35,
                          ),
                        ),
                      ),
                      if (weather.condition?['icon'] != null)
                        Image.network(
                          'https:${weather.condition!['icon']}',
                          width: 300,
                          height: 150,
                        ),
                      Center(
                        child: Text(
                          weather.condition?['text'] ?? '',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 3,
                            color: Color.fromARGB(255, 105, 101, 101),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 30,
                                  child: Image.asset('images/rain.png'),
                                ),
                                const SizedBox(width: 8,),
                                Text('${weather.precip} inchs'),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 30,
                                  child: Image.asset('images/wind.png'),
                                ),
                                const SizedBox(width: 8,),
                                Text('${weather.windMph} mph'),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 30,
                                  child: Image.asset('images/air.png'),
                                ),
                                const SizedBox(width: 8,),
                                Text('${weather.pressure} mb'),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      const Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '7days ',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            TextSpan(
                              text: 'FORECAST',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.redAccent,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 20),
                        height: 150,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 7,
                          itemBuilder: (context, index) {
                            return ForcastCard(
                              day: weather.name,
                              image: weather.condition!['icon'],
                              temC: weather.temC,
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
