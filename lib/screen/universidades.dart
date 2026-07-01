import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/universidades_service.dart';

class Universidades extends StatefulWidget {
  const Universidades({super.key});

  @override
  State<Universidades> createState() => _UniversidadesState();
}

class _UniversidadesState extends State<Universidades> {
  final TextEditingController paisController = TextEditingController();

  bool cargando = false;

  List<dynamic> universidades = [];

  Future<void> buscarUniversidades() async {
    if (paisController.text.trim().isEmpty) return;

    setState(() {
      cargando = true;
      universidades.clear();
    });

    try {
      final datos = await UniversidadesService.obtenerUniversidades(
        paisController.text.trim(),
      );

      setState(() {
        universidades = datos;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No fue posible obtener las universidades."),
        ),
      );
    }

    setState(() {
      cargando = false;
    });
  }

  Future<void> abrirPagina(String url) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  void dispose() {
    paisController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Universidades"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: paisController,
              decoration: InputDecoration(
                labelText: "País (en inglés)",
                hintText: "Ejemplo: Dominican Republic",
                prefixIcon: const Icon(Icons.public),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: cargando ? null : buscarUniversidades,
                icon: const Icon(Icons.search),
                label: const Text("Buscar"),
              ),
            ),

            const SizedBox(height: 20),

            if (cargando)
              const Expanded(
                child: Center(
                  child: CircularProgressIndicator(),
                ),
              ),

            if (!cargando)
              Expanded(
                child: universidades.isEmpty
                    ? const Center(
                        child: Text(
                          "No hay resultados.",
                          style: TextStyle(fontSize: 18),
                        ),
                      )
                    : ListView.builder(
                        itemCount: universidades.length,
                        itemBuilder: (context, index) {
                          final universidad = universidades[index];

                          final dominio = universidad["domains"] != null &&
                                  universidad["domains"].isNotEmpty
                              ? universidad["domains"][0]
                              : "No disponible";

                          final web = universidad["web_pages"] != null &&
                                  universidad["web_pages"].isNotEmpty
                              ? universidad["web_pages"][0]
                              : "";

                          return Card(
                            elevation: 4,
                            margin: const EdgeInsets.only(bottom: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(15),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Text(
                                    universidad["name"],
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  Text(
                                    "Dominio: $dominio",
                                  ),

                                  const SizedBox(height: 15),

                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton.icon(
                                      onPressed: web.isEmpty
                                          ? null
                                          : () => abrirPagina(web),
                                      icon: const Icon(Icons.language),
                                      label: const Text("Visitar sitio web"),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
          ],
        ),
      ),
    );
  }
}