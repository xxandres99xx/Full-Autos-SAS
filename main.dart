import 'package:flutter/material.dart';

void main() {
  runApp(const ServitecaApp());
}

class ServitecaApp extends StatelessWidget {
  const ServitecaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Full Autos SAS',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
      routes: {
        '/info': (context) => const InfoPage(),
        '/servicios': (context) => const ServiciosPage(),
        '/tecnicos': (context) => const TecnicosPage(),
        '/registro': (context) => const RegistroPage(),
        '/colaboradores': (context) => const ColaboradoresPage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage("assets/logo.png"),
            ),
            const SizedBox(height: 16),
            const Text(
              "Full Autos SAS",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/info'),
              child: const Text("Información"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/servicios'),
              child: const Text("Servicios"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/tecnicos'),
              child: const Text("Técnicos"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/registro'),
              child: const Text("Aspirantes"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/colaboradores'),
              child: const Text("Colaboradores"),
            ),
          ],
        ),
      ),
    );
  }
}


class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Información")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            InfoCard(
              title: "Acerca de Nosotros",
              content:
              "Full Autos SAS es un taller especializado en servicios automotrices con más de 15 años de experiencia. "
                  "Nos dedicamos a brindar soluciones integrales para el mantenimiento y reparación de vehículos, "
                  "garantizando la más alta calidad en nuestros servicios.",
            ),
            InfoCard(
              title: "Trayectoria",
              content:
              "2009 - Fundación\n"
                  "Inicio como pequeño taller familiar\n"
                  "2015 - Expansión\n"
                  "Ampliación de instalaciones y equipo\n"
                  "2020 - Modernización\n"
                  "Implementación de tecnología avanzada\n"
                  "2024 - Presente\n"
                  "Líder en servicios automotrices",
            ),
            InfoCard(
              title: "Nuestra Misión",
              content:
              "Brindar servicios automotrices de excelencia, utilizando tecnología de vanguardia y un equipo altamente capacitado, "
                  "para garantizar la seguridad y satisfacción de nuestros clientes, contribuyendo al bienestar de la comunidad.",
            ),
            InfoCard(
              title: "Nuestra Visión",
              content:
              "Ser reconocidos como la serviteca líder en la región, destacando por nuestra innovación, calidad en el servicio "
                  "y compromiso con el medio ambiente, anticipándonos a las necesidades futuras del sector automotriz.",
            ),
          ],
        ),
      ),
    );
  }
}


class InfoCard extends StatelessWidget {
  final String title;
  final String content;

  const InfoCard({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(content, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}


class ServiciosPage extends StatelessWidget {
  const ServiciosPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text("Pantalla de Servicios")));
}

class TecnicosPage extends StatelessWidget {
  const TecnicosPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text("Pantalla de Técnicos")));
}

class RegistroPage extends StatelessWidget {
  const RegistroPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text("Formulario de Hoja de Vida")));
}

class ColaboradoresPage extends StatelessWidget {
  const ColaboradoresPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text("Pantalla de Colaboradores")));
}
