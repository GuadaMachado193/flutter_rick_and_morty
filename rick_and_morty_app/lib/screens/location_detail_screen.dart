import 'package:flutter/material.dart';

class LocationDetailScreen extends StatelessWidget {
  final Map location;
  LocationDetailScreen({required this.location});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(location['name'])),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nombre: ${location['name']}', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text('Tipo: ${location['type']}'),
            Text('Dimensión: ${location['dimension']}'),
            SizedBox(height: 16),
            Text('Residentes:', style: TextStyle(fontWeight: FontWeight.bold)),
            ...List<Widget>.from(location['residents'].map<Widget>((res) => Text(res))),
          ],
        ),
      ),
    );
  }
}