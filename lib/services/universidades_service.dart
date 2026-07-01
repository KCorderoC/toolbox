import 'dart:convert';
import 'package:http/http.dart' as http;

class UniversidadesService {
  static Future<List<dynamic>> obtenerUniversidades(String pais) async {
    final url = Uri.parse(
      "https://adamix.net/proxy.php?country=${Uri.encodeComponent(pais)}",
    );

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);

      if (datos is List) {
        return datos;
      }

      return [];
    } else {
      throw Exception("No fue posible obtener las universidades.");
    }
  }
}