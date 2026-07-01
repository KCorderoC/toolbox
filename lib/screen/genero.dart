import 'package:flutter/material.dart';
import '../services/genero_service.dart';

class Genero extends StatefulWidget {
  const Genero({super.key});

  @override
  State<Genero> createState() => _GeneroState();
}

class _GeneroState extends State<Genero> {
  final TextEditingController nombreController = TextEditingController();

  bool cargando = false;

  String? genero;
  double? probabilidad;

  Color colorFondo = Colors.white;

  Future<void> consultarGenero() async {
    if (nombreController.text.trim().isEmpty) return;

    setState(() {
      cargando = true;
    });

    try {
      final resultado = await GeneroService.obtenerGenero(
        nombreController.text.trim(),
      );

      genero = resultado["gender"];
      probabilidad = resultado["probability"];

      if (genero == "male") {
        colorFondo = Colors.blue.shade200;
      } else if (genero == "female") {
        colorFondo = Colors.pink.shade200;
      } else {
        colorFondo = Colors.grey.shade300;
      }
    } catch (e) {
      genero = null;
      probabilidad = null;
      colorFondo = Colors.grey.shade300;
    }

    setState(() {
      cargando = false;
    });
  }

  @override
  void dispose() {
    nombreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      appBar: AppBar(
        title: const Text("Predicción de Género"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 20),

            TextField(
              controller: nombreController,
              decoration: InputDecoration(
                labelText: "Nombre",
                hintText: "Ejemplo: María",
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: cargando ? null : consultarGenero,
                icon: const Icon(Icons.search),
                label: const Text("Consultar"),
              ),
            ),

            const SizedBox(height: 35),

            if (cargando)
              const CircularProgressIndicator(),

            if (!cargando && genero != null)
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    children: [

                      Icon(
                        genero == "male"
                            ? Icons.male
                            : Icons.female,
                        size: 90,
                        color: genero == "male"
                            ? Colors.blue
                            : Colors.pink,
                      ),

                      const SizedBox(height: 20),

                      Text(
                        genero == "male"
                            ? "Masculino"
                            : "Femenino",
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        "Probabilidad: ${(probabilidad! * 100).toStringAsFixed(1)} %",
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            if (!cargando && genero == null)
              const Padding(
                padding: EdgeInsets.only(top: 20),
                child: Text(
                  "Introduce un nombre para realizar la consulta.",
                  style: TextStyle(fontSize: 16),
                ),
              ),
          ],
        ),
      ),
    );
  }
}