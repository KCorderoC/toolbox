import 'dart:convert';
import 'package:http/http.dart' as http;

class PokemonService {
  static Future<Map<String, dynamic>> obtenerPokemon(String nombre) async {
    final url = Uri.parse(
      "https://pokeapi.co/api/v2/pokemon/${nombre.toLowerCase()}",
    );

    final respuesta = await http.get(url);

    if (respuesta.statusCode == 200) {
      return jsonDecode(respuesta.body);
    } else {
      throw Exception("Pokémon no encontrado.");
    }
  }
}