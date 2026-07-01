import 'package:flutter/material.dart';

import 'genero.dart';
import 'edad.dart';
import 'pokemon.dart';
import 'clima.dart';
import 'universidades.dart';
import 'noticias.dart';
import 'acerca_de.dart';

class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  bool abierto = false;

  final List<_ToolData> tools = [
    _ToolData(
      "Género",
      Icons.person,
      const Genero(),
    ),
    _ToolData(
      "Edad",
      Icons.cake,
      const Edad(),
    ),
    _ToolData(
      "Pokémon",
      Icons.catching_pokemon,
      const Pokemon(),
    ),
    _ToolData(
      "Clima",
      Icons.cloud,
      const Clima(),
    ),
    _ToolData(
      "Universidades",
      Icons.school,
      const Universidades(),
    ),
    _ToolData(
      "Noticias",
      Icons.article,
      const Noticias(),
    ),
    _ToolData(
      "Acerca de",
      Icons.info,
      const AcercaDe(),
    ),
  ];

  void abrirCaja() {
    if (!abierto) {
      setState(() {
        abierto = true;
      });
    }
  }

  void abrirPantalla(Widget pantalla) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => pantalla,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0B1020),
              Color(0xFF1E3A8A),
              Color(0xFF2563EB),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final size = constraints.biggest;

            final cajaX = size.width / 2 - 110;
            final cajaY = size.height - 170;

            final positions = [
              Offset(size.width * 0.12, size.height * 0.20),
              Offset(size.width * 0.60, size.height * 0.20),
              Offset(size.width * 0.12, size.height * 0.38),
              Offset(size.width * 0.60, size.height * 0.38),
              Offset(size.width * 0.12, size.height * 0.56),
              Offset(size.width * 0.60, size.height * 0.56),
              Offset(size.width * 0.36, size.height * 0.74),
            ];

            return Stack(
              children: [
                // Texto superior
                const Positioned(
                  top: 80,
                  left: 20,
                  right: 20,
                  child: Text(
                    "🧰 Toolbox Mágica\nToca la caja para descubrir las herramientas",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Caja
                Positioned(
                  left: cajaX,
                  top: cajaY,
                  child: GestureDetector(
                    onTap: abrirCaja,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 350),
                      transitionBuilder: (child, animation) {
                        return ScaleTransition(
                          scale: animation,
                          child: child,
                        );
                      },
                      child: Image.asset(
                        abierto
                            ? "media/open.png"
                            : "media/close.png",
                        key: ValueKey(abierto),
                        width: 220,
                      ),
                    ),
                  ),
                ),

                // Tarjetas
                ...List.generate(tools.length, (i) {
                  final tool = tools[i];

                  return AnimatedPositioned(
                    duration: Duration(
                      milliseconds: 500 + (i * 70),
                    ),
                    curve: Curves.easeOutBack,
                    left: abierto ? positions[i].dx : cajaX + 60,
                    top: abierto ? positions[i].dy : cajaY + 40,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: abierto ? 1 : 0,
                      child: AnimatedScale(
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeOutBack,
                        scale: abierto ? 1 : 0.2,
                        child: GestureDetector(
                          onTap: () => abrirPantalla(tool.pantalla),
                          child: Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(22),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.20),
                                  blurRadius: 12,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  tool.icon,
                                  size: 38,
                                  color: Colors.blue,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  tool.name,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ToolData {
  final String name;
  final IconData icon;
  final Widget pantalla;

  _ToolData(
    this.name,
    this.icon,
    this.pantalla,
  );
}