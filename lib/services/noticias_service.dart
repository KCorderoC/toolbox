import 'dart:convert';
import 'package:http/http.dart' as http;

class NoticiasService {
  static Future<List<dynamic>> obtenerNoticias() async {

    final url = Uri.parse(
      "https://blog.mozilla.org/wp-json/wp/v2/posts?per_page=3&_embed",
    );

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      return jsonDecode(respuesta.body);
    } else {
      throw Exception("No se pudieron obtener las noticias.");
    }
  }
}