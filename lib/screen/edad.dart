import 'package:flutter/material.dart';
import '../services/edad_service.dart';

class Edad extends StatefulWidget {
  const Edad({super.key});

  @override
  State<Edad> createState() => _EdadState();
}

class _EdadState extends State<Edad> {
  final TextEditingController nombreController = TextEditingController();

  bool cargando = false;
  int? edad;
  String mensaje = "";
  String imagen = "";

  Future<void> consultarEdad() async {
    if (nombreController.text.trim().isEmpty) return;

    setState(() {
      cargando = true;
    });

    try {
      final resultado =
          await EdadService.obtenerEdad(nombreController.text.trim());

      edad = resultado;

      if (edad == null) {
        mensaje = "No fue posible estimar la edad.";
        imagen = "";
      } else if (edad! < 30) {
        mensaje = "Eres joven";
        imagen = "media/joven.jpeg";
      } else if (edad! < 60) {
        mensaje = "Eres adulto";
        imagen = "media/adulto.jpeg";
      } else {
        mensaje = "Eres anciano";
        imagen = "media/anciano.jpeg";
      }
    } catch (e) {
      mensaje = "Ocurrió un error.";
      imagen = "";
      edad = null;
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
      appBar: AppBar(
        title: const Text("Predicción de Edad"),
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
                hintText: "Ejemplo: Juan",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                prefixIcon: const Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: cargando ? null : consultarEdad,
                icon: const Icon(Icons.search),
                label: const Text("Consultar"),
              ),
            ),

            const SizedBox(height: 30),

            if (cargando)
              const CircularProgressIndicator(),

            if (!cargando && edad != null)
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [

                      if (imagen.isNotEmpty)
                        Image.asset(
                          imagen,
                          height: 180,
                        ),

                      const SizedBox(height: 20),

                      Text(
                        "Edad estimada",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "$edad años",
                        style: const TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text(
                        mensaje,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            if (!cargando &&
                edad == null &&
                mensaje.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  mensaje,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 18,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}