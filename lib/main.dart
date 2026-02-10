import 'package:flutter/material.dart';

void main() => runApp(const AppPerfumeria());

class AppPerfumeria extends StatelessWidget {
  const AppPerfumeria({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perfumería',
      theme: ThemeData(useMaterial3: true), // Opcional: para un look más moderno
      home: const Empleado(),
    );
  }
} // fin clase AppPerfumeria

class Empleado extends StatelessWidget {
  const Empleado({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Perfumeria Damian Neivy"),
        backgroundColor: Colors.blue,
        actions: const [
          Icon(Icons.bedroom_child),
          SizedBox(width: 10),
          Icon(Icons.flight),
          SizedBox(width: 15),
        ],
      ),
      drawer: const Drawer(),
      // EL ERROR ESTABA AQUÍ: Faltaba la propiedad "body"
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF660000), // Guinda profundo
                    Color(0xFF2A0000), // Guinda casi negro
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white24,
                    backgroundImage: NetworkImage(
                      'https://raw.githubusercontent.com/damian56667/IAMoviles_Act5_appBarCard_Gpo_6I/refs/heads/main/nava.jpg',
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text(
                          'Damian Dominguez',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Gerente de ventas',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} // fin clase Empleado