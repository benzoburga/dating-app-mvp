import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/bouncy_connect_button.dart';

class CreatePage extends StatefulWidget {
  const CreatePage({super.key});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  bool _searching = false;
  String _randomPhrase = '';

  final List<String> _phrases = [
    "Lo que más le genera atracción es el estatus social del hombre 🤵‍♂️",
    "No puedes tratar a las mujeres creyendo que funcionan como tú 💡",
    "Lo que más te va a fortalecer emocionalmente es aprender a dejar ir 🌱",
    "Cada interacción con una mujer es una oportunidad de conectar con un ser humano. Elimina el ego de la ecuación💕",
    "No es lo mismo desear que babosear. No es lo mismo expresar atracción que demostrar necesidad.",
    "Ser confiado consiste en saber que se sentirán emociones incómodas y actuar igualmente. El hombre confiado lo es porque se expone a sentir.",
    "La vulnerabilidad es el camino de las verdaderas relaciones humanas y el camino para convertirse en una persona verdaderamente atractiva.",
    "Polarizar es, y será... tu mejor ARMA",
    "Si crees que el éxito con las mujeres es la cantidad con las que te acuestas, tu vida emocional se va a volver algo tan objetificado como las mujeres que conozcas",
    "Elimina tus creencias limitantes... Te ayudará a expresarte mejor 💭",
    "Sé mas atrevido... no tengas miedo de expresar tus deseos asertivamente 💭",
  ];


  String _getRandomPhrase() {
    final r = Random();
    return _phrases[r.nextInt(_phrases.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFDEE9), Color(0xFFB5FFFC)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _searching ? _buildSearching() : _buildIdle(),
            ),
          ),
        ),
      ),
    );
  }

  // Estado inicial
  Widget _buildIdle() {
    return Column(
      key: const ValueKey('idle'),
      mainAxisSize: MainAxisSize.min,
      children: [
        BouncyConnectButton(
          size: 150,
          label: 'Conectar',
          onTap: () {
            setState(() {
              _searching = true;
              _randomPhrase = _getRandomPhrase(); // se genera al iniciar búsqueda
            });
          },
        ),
      ],
    );
  }

  // Estado "Buscando..."
  Widget _buildSearching() {
    return Column(
      key: const ValueKey('searching'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        BouncyConnectButton(
          size: 150,
          label: 'Conectando…',
          enabled: false,
          onTap: () {},
        ),
        const SizedBox(height: 20),
        const CircularProgressIndicator(),
        const SizedBox(height: 12),
        const Text('Buscando conexión…', style: TextStyle(fontSize: 16)),
        const SizedBox(height: 16),
        TextButton(
          onPressed: () {
            setState(() {
              _searching = false;
            });
          },
          child: const Text('Cancelar', style: TextStyle(color: Colors.redAccent)),
        ),
        const SizedBox(height: 40),

        // 👇 frase aleatoria SOLO aquí
        Text(
          _randomPhrase,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 18,
            fontStyle: FontStyle.italic,
            color: Colors.redAccent,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
