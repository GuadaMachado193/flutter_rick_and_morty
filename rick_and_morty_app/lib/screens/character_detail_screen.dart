import 'package:flutter/material.dart';

class CharacterDetailScreen extends StatelessWidget {
  final Map character;
  CharacterDetailScreen({required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(//EVB
      appBar: AppBar(title: Text(character['name'])),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(character['image'], height: 200),
            SizedBox(height: 16),
            Text(character['name'], style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text('Estado: ${character['status']}'),
            Text('Especie: ${character['species']}'),
            Text('Género: ${character['gender']}'),
            Text('Origen: ${character['origin']['name']}'),
            Text('Última ubicación: ${character['location']['name']}'),
            SizedBox(height: 16),
            Text('Episodios:', style: TextStyle(fontWeight: FontWeight.bold)),
            ...List<Widget>.from(character['episode'].map<Widget>((ep) => Text(ep))),
          ],
        ),
      ),
    );
  }
}