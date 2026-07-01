import 'dart:convert';
import 'package:http/http.dart' as http;

class GeneroService {
  static Future<Map<String, dynamic>> obtenerGenero(String nombre) async {
    final url = Uri.parse(
      "https://api.genderize.io/?name=$nombre",
    );

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      return json.decode(respuesta.body);
    } else {
      throw Exception("Error al consultar la API.");
    }
  }
}