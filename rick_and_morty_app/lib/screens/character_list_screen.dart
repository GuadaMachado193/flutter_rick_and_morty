import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'character_detail_screen.dart';

class CharacterListScreen extends StatefulWidget {
  @override
  _CharacterListScreenState createState() => _CharacterListScreenState();
}

class _CharacterListScreenState extends State<CharacterListScreen> {
  int _page = 1;
  List _characters = [];
  bool _isLoading = false;
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    _fetchMore();
  }

  void _fetchMore() async {
    if (_isLoading || !_hasMore) return;
    setState(() { _isLoading = true; });
    try {
      final data = await ApiService.fetchCharacters(_page);
      setState(() {
        _characters.addAll(data['results']);
        _page++;
        _hasMore = data['info']['next'] != null;
      });
    } catch (e) {
    
    }
    setState(() { _isLoading = false; });
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification scrollInfo) {
        if (!_isLoading && _hasMore && scrollInfo.metrics.pixels == scrollInfo.metrics.maxScrollExtent) {
          _fetchMore();
        } 
        return false;
      },
      child: ListView.builder(
        itemCount: _characters.length + 1,
        itemBuilder: (context, index) {
          if (index == _characters.length) {
            return _isLoading ? Center(child: CircularProgressIndicator()) : SizedBox();
          }
          final character = _characters[index];
          return Card(
            child: ListTile(
              leading: Image.network(character['image'], width: 50),
              title: Text(character['name']),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CharacterDetailScreen(character: character)),
                );//navegar pantalla de detalles
              },
            ),
          );
        },
      ),
    );
  }
}