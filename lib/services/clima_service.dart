import 'dart:convert';
import '../models/clima.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5/weather?q=la%20ceiba&appid=87048bbe79be5585f2ae65060d01c172';

  Future<Clima> fetchClima() async {
    final Uri url = Uri.parse(_baseUrl);
    
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        
        return Clima.fromJson(jsonResponse);
      } else {
        throw Exception('Error al cargar el clima: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error al cargar el clima: $e');
    }
  }
}