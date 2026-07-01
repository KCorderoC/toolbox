import 'dart:convert';
import 'package:http/http.dart' as http;

class ClimaService {
  static Future<Map<String, dynamic>> obtenerClima() async {
    final url = Uri.parse(
      "https://api.open-meteo.com/v1/forecast?latitude=18.4861&longitude=-69.9312&current_weather=true",
    );

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);

      return datos["current_weather"];
    } else {
      throw Exception("No se pudo obtener el clima.");
    }
  }
}