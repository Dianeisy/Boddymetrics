import 'dart:io'; // Solo si usarás VideoPlayerController.file
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() => runApp(const BodyMetricsApp());

class BodyMetricsApp extends StatelessWidget {
  const BodyMetricsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BodyMetrics',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DashboardScreen(),
    );
  }
}

////////////////////////////////////////////////////////////
/// 🟢 DASHBOARD PRINCIPAL
////////////////////////////////////////////////////////////

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  double height = 1.70;
  int weight = 65;

  int pasos = 6543;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        pasos = 7200;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    double imc = weight / (height * height);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard de Salud"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [

                  TarjetaSalud(
                    titulo: "Peso",
                    icono: Icons.monitor_weight,
                    valor: "$weight kg",
                  ),

                  TarjetaSalud(
                    titulo: "IMC",
                    icono: Icons.favorite,
                    valor: imc.toStringAsFixed(1),
                  ),

                  TarjetaSalud(
                    titulo: "Agua",
                    icono: Icons.water_drop,
                    valor: "1.5 L",
                  ),

                  TarjetaSalud(
                    titulo: "Pasos",
                    icono: Icons.directions_walk,
                    valor: "$pasos",
                  ),
                ],
              ),
            ),

            /// 🔥 BOTÓN YA CONECTADO
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DashboardExtra(),
                  ),
                );
              },
              child: const Text("Ir a Calculadora IMC"),
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// 🔵 TARJETAS ORIGINALES
////////////////////////////////////////////////////////////

class TarjetaSalud extends StatefulWidget {
  final String titulo;
  final IconData icono;
  final String valor;

  const TarjetaSalud({
    super.key,
    required this.titulo,
    required this.icono,
    required this.valor,
  });

  @override
  State<TarjetaSalud> createState() => _TarjetaSaludState();
}

class _TarjetaSaludState extends State<TarjetaSalud> {
  bool activo = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          activo = !activo;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: activo
            ? (Matrix4.identity()..scale(1.05))
            : Matrix4.identity(),
        decoration: BoxDecoration(
          color: activo ? Colors.blue : Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(widget.icono,
                size: 40,
                color: activo ? Colors.white : Colors.black),
            const SizedBox(height: 10),
            Text(widget.titulo),
            const SizedBox(height: 10),
            Text(widget.valor),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// 🆕 DASHBOARD INTERACTIVO (LO QUE TE PIDIERON)
////////////////////////////////////////////////////////////

class DashboardExtra extends StatefulWidget {
  const DashboardExtra({super.key});

  @override
  State<DashboardExtra> createState() => _DashboardExtraState();
}

class _DashboardExtraState extends State<DashboardExtra> {
  double height = 1.70;
  int weight = 65;
  int pasos = 0;
  int agua = 0;

  double get imc => weight / (height * height);

  String estadoAgua() {
    if (agua < 5) return "Falta 💧";
    if (agua <= 8) return "Normal ✅";
    return "Sobrehidratación ⚠️";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard Interno")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [

            TarjetaControl(
              titulo: "Peso",
              icono: Icons.monitor_weight,
              valor: "$weight kg",
              onAdd: () => setState(() => weight++),
              onRemove: () => setState(() => weight--),
            ),

            TarjetaInfoExtra(
              titulo: "IMC",
              icono: Icons.favorite,
              valor: imc.toStringAsFixed(1),
            ),

            TarjetaControl(
              titulo: "Agua",
              icono: Icons.water_drop,
              valor: "$agua vasos\n${estadoAgua()}",
              onAdd: () => setState(() => agua++),
              onRemove: () {
                setState(() {
                  if (agua > 0) agua--;
                });
              },
            ),

            TarjetaControl(
              titulo: "Pasos",
              icono: Icons.directions_walk,
              valor: "$pasos",
              onAdd: () => setState(() => pasos += 500),
              onRemove: () {
                setState(() {
                  if (pasos > 0) pasos -= 500;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// TARJETA CONTROL
////////////////////////////////////////////////////////////

class TarjetaControl extends StatelessWidget {
  final String titulo;
  final IconData icono;
  final String valor;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const TarjetaControl({
    super.key,
    required this.titulo,
    required this.icono,
    required this.valor,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.teal[200],
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icono, size: 35),
          const SizedBox(height: 10),
          Text(titulo),
          const SizedBox(height: 10),
          Text(valor, textAlign: TextAlign.center),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: onRemove, icon: const Icon(Icons.remove)),
              IconButton(onPressed: onAdd, icon: const Icon(Icons.add)),
            ],
          )
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// TARJETA INFO
////////////////////////////////////////////////////////////

class TarjetaInfoExtra extends StatelessWidget {
  final String titulo;
  final IconData icono;
  final String valor;

  const TarjetaInfoExtra({
    super.key,
    required this.titulo,
    required this.icono,
    required this.valor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.purple[200],
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icono, size: 35),
          const SizedBox(height: 10),
          Text(titulo),
          const SizedBox(height: 10),
          Text(valor,
              style:
                  const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}