import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/noticias_service.dart';

class Noticias extends StatefulWidget {
  const Noticias({super.key});

  @override
  State<Noticias> createState() => _NoticiasState();
}

class _NoticiasState extends State<Noticias> {
  bool cargando = true;
  List<dynamic> noticias = [];

  @override
  void initState() {
    super.initState();
    obtenerNoticias();
  }

  Future<void> obtenerNoticias() async {
    setState(() {
      cargando = true;
    });

    try {
      final datos = await NoticiasService.obtenerNoticias();

      setState(() {
        noticias = datos;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No fue posible cargar las noticias."),
        ),
      );
    }

    setState(() {
      cargando = false;
    });
  }

  String limpiarHtml(String texto) {
    return texto
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll("&#8217;", "'")
        .replaceAll("&#8220;", '"')
        .replaceAll("&#8221;", '"')
        .replaceAll("&amp;", "&")
        .replaceAll("&nbsp;", " ")
        .trim();
  }

  Future<void> abrirNoticia(String url) async {
    final uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No se pudo abrir la noticia."),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Noticias"),
        centerTitle: true,
      ),
      body: cargando
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh: obtenerNoticias,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [

                  // 🔥 LOGO LOCAL
                  Center(
                    child: Image.asset(
                      "media/mozilla.png",
                      height: 80,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Center(
                    child: Text(
                      "Últimas noticias del Blog de Mozilla",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  ...noticias.map((noticia) {
                    return Card(
                      elevation: 5,
                      margin: const EdgeInsets.only(bottom: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              limpiarHtml(
                                noticia["title"]["rendered"],
                              ),
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 15),

                            Text(
                              limpiarHtml(
                                noticia["excerpt"]["rendered"],
                              ),
                              textAlign: TextAlign.justify,
                            ),

                            const SizedBox(height: 20),

                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                icon: const Icon(Icons.open_in_new),
                                label: const Text("Visitar noticia"),
                                onPressed: () =>
                                    abrirNoticia(noticia["link"]),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
    );
  }
}