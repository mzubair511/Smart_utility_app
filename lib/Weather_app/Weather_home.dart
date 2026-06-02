import 'package:flutter/material.dart';
import 'package:smart_utility_app/Weather_app/weather_services/weather_services.dart';

import 'Weather_Models/weather_model.dart';
import 'Weather_widgets/weather_card.dart';


class Weather_Screen extends StatefulWidget {
  const Weather_Screen({super.key});

  @override
  State<Weather_Screen> createState() => _Weather_ScreenState();
}

class _Weather_ScreenState extends State<Weather_Screen> {
  final  WeatherServices _weatherServices = WeatherServices();

  final TextEditingController _controler = TextEditingController();

  bool  _isLoading = false;

  Weather? _weather;

  void _getWeather()async{
    setState(() {
      _isLoading = true;
    });
    try{
      final weather =await _weatherServices.featchWeather(_controler.text);
      setState(() {
        _weather = weather ;
        _isLoading = false;
      });
    }
    catch(e){
      setState(() {
        _isLoading = false;
      });

      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()))
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:  Container(
          width:  double.infinity,
          height: double.infinity,
          decoration:BoxDecoration(
              gradient: _weather !=null && _weather!.description.toLowerCase().contains('rain')
                  ? const LinearGradient(
                  colors:[Colors.grey, Colors.blueGrey,],
                  begin: Alignment.topCenter,
                  end:  Alignment.bottomCenter)
                  : _weather !=null && _weather!.description.toLowerCase().contains('clear')
                  ? const LinearGradient(
                  colors:[Colors.orangeAccent, Colors.blueAccent ,],
                  begin: Alignment.topCenter,
                  end:  Alignment.bottomCenter
              )
                  :  const LinearGradient(
                  colors:[Colors.grey, Colors.lightBlueAccent ,],
                  begin: Alignment.topCenter,
                  end:  Alignment.bottomCenter
              )


          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  SizedBox(height: 50,),
                  const Text('Weather App',style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),),
                  const SizedBox(height: 25,),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: TextField(
                      controller: _controler,
                      style:TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                          hintText: 'Enter City Name',
                          hintStyle:const TextStyle(color: Colors.white70 ),
                          filled: true,
                          fillColor:Colors.grey.shade400,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none
                          )
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  ElevatedButton(onPressed: _getWeather,
                      child: Text("Get Weather",style:TextStyle(fontSize:  18),),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade400,
                          foregroundColor: Colors.blue.shade400,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)
                          )
                      )
                  ),
                  if(_isLoading)
                    Padding(padding: EdgeInsets.all(20),
                      child: CircularProgressIndicator(color: Colors.white,),),
                  if(_weather != null)
                    WeatherCard(
                        weather: _weather!)



                ],

              ),
            ),
          ),
        )
    );
  }
}
