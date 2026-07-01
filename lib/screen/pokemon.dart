import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

import '../services/pokemon_service.dart';

class Pokemon extends StatefulWidget {
  const Pokemon({super.key});

  @override
 State<Pokemon> createState() => _PokemonState();
}

class _PokemonState extends State<Pokemon> {
  final TextEditingController nombreController = TextEditingController();

  final AudioPlayer player = AudioPlayer();

  bool cargando = false;

  Map<String, dynamic>? pokemon;

  Future<void> buscarPokemon() async {
    if (nombreController.text.trim().isEmpty) return;

    setState(() {
      cargando = true;
    });

    try {
      final datos = await PokemonService.obtenerPokemon(
        nombreController.text.trim().toLowerCase(),
      );

      setState(() {
        pokemon = datos;
      });
    } catch (e) {
      pokemon = null;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Pokémon no encontrado."),
        ),
      );
    }

    setState(() {
      cargando = false;
    });
  }

  Future<void> reproducirSonido() async {
    if (pokemon == null) return;

    final sonido = pokemon!["cries"]["latest"];

    if (sonido != null && sonido.toString().isNotEmpty) {
      await player.play(
        UrlSource(sonido),
      );
    }
  }

  @override
  void dispose() {
    nombreController.dispose();
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pokémon"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: nombreController,
              decoration: InputDecoration(
                labelText: "Nombre del Pokémon",
                hintText: "Ejemplo: Pikachu",
                prefixIcon: const Icon(Icons.catching_pokemon),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: cargando ? null : buscarPokemon,
                icon: const Icon(Icons.search),
                label: const Text("Buscar"),
              ),
            ),

            const SizedBox(height: 30),

            if (cargando)
              const CircularProgressIndicator(),

            if (!cargando && pokemon != null)
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [

                      Image.network(
                        pokemon!["sprites"]["other"]["official-artwork"]["front_default"],
                        height: 220,
                      ),

                      const SizedBox(height: 20),

                      Text(
                        pokemon!["name"].toString().toUpperCase(),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        "Experiencia base: ${pokemon!["base_experience"]}",
                        style: const TextStyle(fontSize: 18),
                      ),

                      const SizedBox(height: 25),

                      const Text(
                        "Habilidades",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),

                      const SizedBox(height: 10),

                      ...pokemon!["abilities"].map<Widget>((habilidad) {
                        return ListTile(
                          leading: const Icon(Icons.star),
                          title: Text(
                            habilidad["ability"]["name"],
                          ),
                        );
                      }).toList(),

                      const SizedBox(height: 20),

                      ElevatedButton.icon(
                        onPressed: reproducirSonido,
                        icon: const Icon(Icons.volume_up),
                        label: const Text("Reproducir sonido"),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}