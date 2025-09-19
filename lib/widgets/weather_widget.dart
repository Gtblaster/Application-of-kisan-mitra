import 'package:flutter/material.dart';

class WeatherWidget extends StatelessWidget {
  const WeatherWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.wb_sunny),
        title: Text('Weather Forecast'),
        subtitle: Text('Sunny, 25°C'),
      ),
    );
  }
}
