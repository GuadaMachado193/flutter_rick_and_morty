import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const String baseUrl = 'https://rickandmortyapi.com/api';

  static Future<Map<String, dynamic>> fetchCharacters(int page) async {
    final response = await http.get(Uri.parse('$baseUrl/character?page=$page'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Error al cargar personajes');
    }
  }

  static Future<Map<String, dynamic>> fetchLocations(int page) async {
    final response = await http.get(Uri.parse('$baseUrl/location?page=$page'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Error al cargar ubicaciones');
    }
  }

  static Future<Map<String, dynamic>> fetchCharacterById(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/character/$id'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Error al cargar personaje');
    }
  }

  static Future<Map<String, dynamic>> fetchLocationById(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/location/$id'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Error al cargar ubicación');
    }
  }
}