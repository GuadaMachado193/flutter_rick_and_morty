import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'location_detail_screen.dart';

class LocationListScreen extends StatefulWidget {
  @override
  _LocationListScreenState createState() => _LocationListScreenState();
}

class _LocationListScreenState extends State<LocationListScreen> {
  int _page = 1;
  List _locations = [];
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
      final data = await ApiService.fetchLocations(_page);
      setState(() {
        _locations.addAll(data['results']);
        _page++;
        _hasMore = data['info']['next'] != null;
      });
    } catch (e) {
      // Manejo de error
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
        itemCount: _locations.length + 1,
        itemBuilder: (context, index) {
          if (index == _locations.length) {
            return _isLoading ? Center(child: CircularProgressIndicator()) : SizedBox();
          }
          final location = _locations[index];
          return Card(
            child: ListTile(
              title: Text(location['name']),
              subtitle: Text('Tipo: ${location['type']}'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LocationDetailScreen(location: location)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}