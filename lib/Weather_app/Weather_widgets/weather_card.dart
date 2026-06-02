import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';

import '../Weather_Models/weather_model.dart';


class WeatherCard extends StatelessWidget {
  final Weather weather;
  const WeatherCard({super.key, required this.weather});

  String formatData(int timestemp){
    final data = DateTime.fromMillisecondsSinceEpoch(timestemp * 1000);
    return DateFormat('hh:mm:ss').format(data);
  }
  bool isNight() {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return now > weather.sunset || now < weather.sunrise;
  }

  String getWeatherAnimation() {

    String desc = weather.description.toLowerCase();

    if (desc.contains("rain")) {
      return 'assets/rain.json';
    }

    else if (desc.contains("clear")) {
      return isNight()
          ? 'assets/moon.json'
          : 'assets/sunny.json';
    }

    else if (desc.contains("cloud")) {
      return isNight()
          ? 'assets/night_cloudy.json'
          : 'assets/cloudy.json';
    }

    else if (desc.contains("snow")) {
      return 'assets/snowfall.json';
    }

    else {
      return isNight()
          ? 'assets/moon.json'
          : 'assets/sunny.json';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin:  EdgeInsets.all(16),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Color(0xC0F1F1F1)
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Lottie.asset(
                getWeatherAnimation(),
                height: 150,
                width: 150,
              ),
              Text(
                weather.cityName,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(height: 10,),

              Text('${weather.temperature.toStringAsFixed(1)}° C',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold)),
              SizedBox(height: 21,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  Text(
                    'humidity:${weather.humidity}%',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    'wind:${weather.windSpeed}m/s',
                    style: Theme.of(context).textTheme.bodyMedium,
                  )
                ],
              ),
              SizedBox(height: 20,),
              Row(

                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Icon(Icons.wb_sunny_outlined, color: Colors.orange,),
                      Text(
                        'Sunrise',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(formatData(weather.sunrise),
                        style: Theme.of(context).textTheme.bodyMedium,)

                    ],
                  ),

                  Column(
                    children: [
                      Icon(Icons.nights_stay_outlined, color: Colors.purple,),
                      Text(
                        'Sunset',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(formatData(weather.sunset),
                        style: Theme.of(context).textTheme.bodyMedium,)

                    ],
                  ),


                ],
              )


            ],
          ),

        )
      ],
    );
  }
}