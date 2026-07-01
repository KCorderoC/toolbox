import 'dart:convert';
import 'package:http/http.dart' as http;

class EdadService {
  static Future<int?> obtenerEdad(String nombre) async {
    final url = Uri.parse(
      "https://api.agify.io/?name=$nombre",
    );

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);

      return datos["age"];
    } else {
      throw Exception("Error al consultar la API.");
    }
  }
}