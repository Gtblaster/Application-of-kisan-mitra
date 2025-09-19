import 'package:flutter/material.dart';

class MapWidget extends StatelessWidget {
  const MapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.map),
        title: Text('Map View'),
        subtitle: Text('View your farm on the map'),
      ),
    );
  }
}
