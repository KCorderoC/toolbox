import 'package:flutter/material.dart';
import '../services/clima_service.dart';

class Clima extends StatefulWidget {
  const Clima({super.key});

  @override
  State<Clima> createState() => _ClimaState();
}

class _ClimaState extends State<Clima> {
  Map<String, dynamic>? clima;
  bool cargando = true;
  String? error;

  @override
  void initState() {
    super.initState();
    obtenerClima();
  }

  Future<void> obtenerClima() async {
    setState(() {
      cargando = true;
      error = null;
    });

    try {
      final datos = await ClimaService.obtenerClima();

      setState(() {
        clima = datos;
        cargando = false;
      });
    } catch (e) {
      setState(() {
        cargando = false;
        error = "No fue posible obtener el clima.";
      });
    }
  }

  IconData obtenerIcono(int codigo) {
    if (codigo == 0) return Icons.wb_sunny;
    if (codigo >= 1 && codigo <= 3) return Icons.cloud;
    if (codigo >= 45 && codigo <= 48) return Icons.foggy;
    if (codigo >= 51 && codigo <= 67) return Icons.grain;
    if (codigo >= 71 && codigo <= 77) return Icons.ac_unit;
    if (codigo >= 80 && codigo <= 82) return Icons.umbrella;
    if (codigo >= 95) return Icons.thunderstorm;

    return Icons.cloud;
  }

  String descripcionClima(int codigo) {
    switch (codigo) {
      case 0:
        return "Despejado";
      case 1:
      case 2:
      case 3:
        return "Parcialmente nublado";
      case 45:
      case 48:
        return "Neblina";
      case 51:
      case 53:
      case 55:
        return "Llovizna";
      case 61:
      case 63:
      case 65:
        return "Lluvia";
      case 71:
      case 73:
      case 75:
        return "Nieve";
      case 95:
        return "Tormenta";
      default:
        return "Clima variable";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Clima en RD"),
        centerTitle: true,
      ),
      body: Center(
        child: cargando
            ? const CircularProgressIndicator()
            : error != null
                ? Text(error!)
                : Padding(
                    padding: const EdgeInsets.all(20),
                    child: Card(
                      elevation: 6,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(25),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            const Text(
                              "Santo Domingo",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 20),

                            Icon(
                              obtenerIcono(
                                clima!["weathercode"],
                              ),
                              size: 90,
                              color: Colors.orange,
                            ),

                            const SizedBox(height: 15),

                            Text(
                              "${clima!["temperature"]} °C",
                              style: const TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Text(
                              descripcionClima(
                                clima!["weathercode"],
                              ),
                              style: const TextStyle(
                                fontSize: 20,
                              ),
                            ),

                            const SizedBox(height: 20),

                            Text(
                              "Viento: ${clima!["windspeed"]} km/h",
                              style: const TextStyle(fontSize: 18),
                            ),

                            const SizedBox(height: 30),

                            ElevatedButton.icon(
                              onPressed: obtenerClima,
                              icon: const Icon(Icons.refresh),
                              label: const Text("Actualizar"),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
      ),
    );
  }
}