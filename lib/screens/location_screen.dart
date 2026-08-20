import 'package:flutter/material.dart';
import 'package:weather1/screens/city_screen.dart';
import 'package:weather1/utilities/constants.dart';
import 'package:weather1/services/weather.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key, this.locationweather});

  final dynamic locationweather;

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  WeatherModel weather = WeatherModel();

  int temperature = 0;
  int condition = 0;

  String weatherIcon = '';
  String city = '';
  String weatherMessage = '';

  @override
  void initState() {
    super.initState();
    updateUI(widget.locationweather);
  }

  void updateUI(dynamic decodedData) {
    debugPrint('Weather Data: $decodedData');

    try {
      if (decodedData == null) {
        setState(() {
          temperature = 0;
          weatherIcon = 'Error';
          weatherMessage = 'Unable to get weather';
          city = '';
        });
        return;
      }

      double temp = (decodedData['main']['temp'] as num).toDouble();
      temperature = temp.toInt();
      condition = decodedData['weather'][0]['id'];
      weatherIcon = weather.getWeatherIcon(condition);
      weatherMessage = weather.getMessage(temperature);
      city = decodedData['name'] ?? '';

      debugPrint('Temperature: $temperature');
      debugPrint('City: $city');
      debugPrint('Condition: $condition');
      debugPrint('Weather Icon: $weatherIcon');
      debugPrint('Weather Message: $weatherMessage');

      setState(() {});
    } catch (e) {
      debugPrint('Update UI Error: $e');
      setState(() {
        temperature = 0;
        weatherIcon = 'Error';
        weatherMessage = 'Error loading weather';
        city = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        constraints: const BoxConstraints.expand(),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/2.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  TextButton(
                    onPressed: () async {
                      var weatherData = await weather.getLocationWeather();
                      updateUI(weatherData);
                    },
                    child: const Icon(
                      Icons.near_me,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      var typedName = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return const CityScreen();
                          },
                        ),
                      );
                      if (typedName != null) {
                        var weatherData = await weather.getCityWeather(
                          typedName,
                        );
                        updateUI(weatherData);
                      }
                    },
                    child: const Icon(
                      Icons.location_city,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Row(
                  children: <Widget>[
                    Text(
                      '$temperature°',
                      textAlign: TextAlign.right,
                      style: kTempTextStyle,
                    ),
                    const SizedBox(width: 15),
                    Text(weatherIcon, style: const TextStyle(fontSize: 50)),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(right: 15.0, bottom: 20.0),
                child: Text(
                  city.isEmpty ? weatherMessage : '$weatherMessage in $city!',
                  textAlign: TextAlign.right,
                  style: kMessageTextStyle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
