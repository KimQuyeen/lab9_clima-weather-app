import 'package:lab9/services/location.dart';
import 'package:lab9/services/network.dart';

const apiKey = '3bab5d35f82f44a3985180743261604';

class WeatherModel {
  // 1. Hàm trả về Emoji/Icon dựa trên mã thời tiết (Condition Code)
  String getWeatherIcon(int condition) {
    if (condition == 1000) return '☀️'; // Sunny
    if (condition <= 1009) return '☁️'; // Cloudy
    if (condition <= 1117) return '🌫️'; // Mist/Fog
    if (condition <= 1195) return '🌧️'; // Rain
    if (condition <= 1225) return '❄️'; // Snow
    if (condition <= 1282) return '⛈️'; // Thunder
    return '🌈';
  }

  // 2. Hàm trả về link ảnh nền Unsplash (Member 2 đã viết rất tốt)
 String getBackgroundImage(int condition) {
  // Ảnh Nắng (Clear/Sunny)
  if (condition == 1000) 
    return 'https://images.unsplash.com/photo-1592210454359-9043f067919b?q=80&w=1000&auto=format&fit=crop';
  
  // Ảnh Mây (Cloudy/Overcast)
  if (condition <= 1009) 
    return 'https://images.unsplash.com/photo-1499951360447-b19be8fe80f5?q=80&w=1000&auto=format&fit=crop';
  
  // Ảnh Mưa (Rain)
  if (condition <= 1195) 
    return 'https://images.unsplash.com/photo-1519692938311-5875218a1932?q=80&w=1000&auto=format&fit=crop';
    
  // Mặc định (Bầu trời đêm/U ám)
  return 'https://images.unsplash.com/photo-1534088568595-a066f710b721?q=80&w=1000&auto=format&fit=crop';
}
  // 3. Lấy thời tiết dựa trên tọa độ GPS hiện tại (bao gồm dự báo 3 ngày)
  Future<dynamic> getLocationWeather() async {
    Location location = Location();
    await location.getCurrentLocation();
    
    // Nếu không lấy được vị trí, dùng mặc định Da Nang
    String target = (location.latitude != null) 
        ? '${location.latitude},${location.longitude}' 
        : 'Da Nang';

    NetworkHelper networkHelper = NetworkHelper(
        'http://api.weatherapi.com/v1/forecast.json?key=$apiKey&q=$target&days=3&lang=vi');

    return await networkHelper.getData();
  }

  // 4. Lấy thời tiết dựa trên tên thành phố (Search function)
  Future<dynamic> getCityWeather(String cityName) async {
    NetworkHelper networkHelper = NetworkHelper(
        'http://api.weatherapi.com/v1/forecast.json?key=$apiKey&q=$cityName&days=3&lang=vi');
    return await networkHelper.getData();
  }
}