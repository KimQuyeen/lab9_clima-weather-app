import 'package:flutter/material.dart';
import 'package:lab9/weather.dart';

// --- Đừng thiếu Class này ---
class LocationScreen extends StatefulWidget {
  final locationWeather;
  LocationScreen({this.locationWeather});

  @override
  _LocationScreenState createState() => _LocationScreenState();
}
// ----------------------------

class _LocationScreenState extends State<LocationScreen> {
  WeatherModel weather = WeatherModel();
  
  // Khởi tạo giá trị mặc định để tránh lỗi Null ban đầu
  int temperature = 0;
  String weatherIcon = '⌛';
  String cityName = 'Đang tải...';
  String weatherDesc = 'Vui lòng chờ...';
  String bgImage = 'https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?q=80&w=1000&auto=format&fit=crop';

  @override
  void initState() {
    super.initState();
    updateUI(widget.locationWeather);
  }

  void updateUI(dynamic weatherData) {
    setState(() {
      if (weatherData == null) {
        temperature = 0;
        weatherIcon = '❌';
        cityName = 'Lỗi kết nối';
        weatherDesc = "Kiểm tra API Key hoặc Internet";
        return;
      }
      
      // Truy cập dữ liệu an toàn từ WeatherAPI
      double temp = weatherData['current']['temp_c'].toDouble();
      temperature = temp.toInt();
      
      cityName = weatherData['location']['name'];
      weatherDesc = weatherData['current']['condition']['text'];
      
      int conditionCode = weatherData['current']['condition']['code'];
      weatherIcon = weather.getWeatherIcon(conditionCode);
      bgImage = weather.getBackgroundImage(conditionCode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(bgImage),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Nhập tên thành phố...',
                    hintStyle: TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.white24,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: Icon(Icons.search, color: Colors.white),
                  ),
                  onSubmitted: (value) async {
                    var weatherData = await weather.getCityWeather(value);
                    updateUI(weatherData);
                  },
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(weatherIcon, style: TextStyle(fontSize: 100.0)),
                    Text('$temperature°C', style: TextStyle(fontSize: 90.0, fontWeight: FontWeight.w900, color: Colors.white)),
                    Text(weatherDesc.toUpperCase(), style: TextStyle(fontSize: 18, letterSpacing: 2, color: Colors.white70)),
                    SizedBox(height: 10),
                    Text('📍 $cityName', style: TextStyle(fontSize: 25.0, color: Colors.white)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 50),
                child: FloatingActionButton.extended(
                  backgroundColor: Colors.white30,
                  onPressed: () async {
                    var weatherData = await weather.getLocationWeather();
                    updateUI(weatherData);
                  },
                  label: Text('Vị trí hiện tại', style: TextStyle(color: Colors.white)),
                  icon: Icon(Icons.gps_fixed, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}