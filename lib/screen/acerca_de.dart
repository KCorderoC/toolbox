import 'package:flutter/material.dart';

class AcercaDe extends StatelessWidget {
  const AcercaDe({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Acerca de"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // FOTO
            const CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage("media/foto_cv.jpeg"),
            ),

            const SizedBox(height: 20),

            // NOMBRE
            const Text(
              "Katerin Cordero Cubilete",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Estudiante de Desarrollo de Software",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            _infoTile(
              Icons.school,
              "Institución",
              "Instituto Tecnológico de Las Américas (ITLA)",
            ),

            const SizedBox(height: 15),

            _infoTile(
              Icons.email,
              "Correo",
              "katerincorderocubilete@gmail.com",
            
            ),

            const SizedBox(height: 15),

            _infoTile(
              Icons.phone,
              "Teléfono",
              "809-875-3996",
            ),

            const SizedBox(height: 15),

            _infoTile(
              Icons.code,
              "GitHub",
              "https://github.com/KCorderoC",
            ),

            const SizedBox(height: 15),

            _infoTile(
              Icons.work,
              "LinkedIn",
              "https://linkedin.com/in/KCorderoC",
            ),

            const SizedBox(height: 35),

            const Divider(),

            const SizedBox(height: 15),

            const Text(
              "ToolBox Mágica",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Aplicación desarrollada en Flutter que integra diferentes servicios web mediante APIs públicas. "
              "Permite consultar el género y la edad estimada de una persona, buscar universidades por país, "
              "visualizar el clima en República Dominicana, obtener información de Pokémon y mostrar noticias desde WordPress.",
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Versión 1.0.0",
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(IconData icono, String titulo, String dato) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(
          icono,
          color: Colors.blue,
        ),
        title: Text(titulo),
        subtitle: Text(dato),
      ),
    );
  }
}