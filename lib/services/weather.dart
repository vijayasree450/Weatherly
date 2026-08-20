import 'package:weather1/services/location.dart';
import 'package:weather1/services/networking.dart';

const String apikey = '872f4736f3cc805728a9d755c489f99f';
const String openWeatherMapURL =
    'https://api.openweathermap.org/data/2.5/weather';

class WeatherModel {
  String getWeatherIcon(int condition) {
    if (condition < 300) {
      return '⛈️'; // Thunderstorm
    } else if (condition < 400) {
      return '🌦️'; // Drizzle
    } else if (condition < 600) {
      return '🌧️'; // Rain
    } else if (condition < 700) {
      return '❄️'; // Snow
    } else if (condition < 800) {
      return '🌫️'; // Mist/Fog
    } else if (condition == 800) {
      return '☀️'; // Clear sky
    } else if (condition <= 804) {
      return '☁️'; // Clouds
    } else {
      return '🌈';
    }
  }

  String getMessage(int temp) {
    if (temp > 25) {
      return "It's ice cream time 🍦";
    } else if (temp > 20) {
      return "It's a wonderful day 🌤️";
    } else if (temp > 10) {
      return "Bring a sweater 🧥";
    } else {
      return "Bring a scarf 🧣";
    }
  }

  Future<dynamic> getCityWeather(String cityName) async {
    if (apikey == 'YOUR_API_KEY' || apikey.trim().isEmpty) {
      return getMockWeatherData(cityName);
    }

    var url = '$openWeatherMapURL?q=$cityName&appid=$apikey&units=metric';
    Networking networking = Networking(url);
    var weatherData = await networking.getData();
    if (weatherData == null) {
      return getMockWeatherData(cityName);
    }
    return weatherData;
  }

  Future<dynamic> getLocationWeather() async {
    Location location = Location();
    try {
      await location.getCurrentLocation();
    } catch (e) {
      // If location fails, return fallback mock weather for default location
      return getMockWeatherData('San Francisco');
    }

    if (apikey == 'YOUR_API_KEY' || apikey.trim().isEmpty) {
      return getMockWeatherData('Current Location');
    }

    var url =
        '$openWeatherMapURL?lat=${location.latitude}&lon=${location.longitude}&appid=$apikey&units=metric';
    Networking networking = Networking(url);
    var weatherData = await networking.getData();
    if (weatherData == null) {
      return getMockWeatherData('Current Location');
    }
    return weatherData;
  }

  dynamic getMockWeatherData(String cityName) {
    int condition = 800;
    double temp = 22.0;

    String normalized = cityName.toLowerCase().trim();
    if (normalized.contains('london')) {
      temp = 12.0;
      condition = 500;
    } else if (normalized.contains('paris')) {
      temp = 18.0;
      condition = 802;
    } else if (normalized.contains('tokyo')) {
      temp = 25.0;
      condition = 800;
    } else if (normalized.contains('mumbai')) {
      temp = 32.0;
      condition = 299;
    } else if (normalized.contains('new york')) {
      temp = 8.0;
      condition = 600;
    }

    return {
      'main': {'temp': temp},
      'weather': [
        {'id': condition},
      ],
      'name': cityName,
    };
  }
}
