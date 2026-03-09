import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color.fromARGB(255, 101, 74, 148)),
      home: const GestureExpo(),
    );
  }
}

class GestureExpo extends StatefulWidget {
  const GestureExpo({super.key});

  @override
  State<GestureExpo> createState() => _GestureExpoState();
}

class _GestureExpoState extends State<GestureExpo> {
  Offset _position = const Offset(150, 300);

  double _size = 100;

  Color _color = const Color.fromARGB(255, 81, 90, 207);

  final Random _random = Random();

  Color _randomColor() {
    return Color.fromARGB(
      255,
      _random.nextInt(256),
      _random.nextInt(256),
      _random.nextInt(256),
    );
  }


  void _doubleTapAnimation() async {

    // pa agrandar
    setState(() {
      _size = 200;
    });
    await Future.delayed(const Duration(milliseconds: 200));
    setState(() {
      _size = 100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'El Cuadrado Nerviosooo 😰 ',
          style: TextStyle(backgroundColor: Color.fromARGB(255, 59, 97, 133), color: Colors.white,),
        ),
      ),
      body: Stack(
        children: [
          Positioned( 
            top: 40,
            left: 20,
            child: Text(
              "RETO:\n"
              "Tap = color aleatorio\n" 
              "Double Tap = aumentar tamaño\n"
              "Arrastrar = mover",
              style: const TextStyle(fontSize: 16),
            ),
          ),

          Positioned(
            left: _position.dx,
            top: _position.dy,
            child: GestureDetector(
              // pa cambiar el color
              onTap: () {
                setState(() {
                  _color = _randomColor();
                });
              },

              // DOUBLE TAP
              onDoubleTap: _doubleTapAnimation,

              // PAN
              onPanUpdate: (details) {
                setState(() {
                  _position += details.delta;
                });
              },

              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: _size,
                height: _size,
                decoration: BoxDecoration(
                  color: _color,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(blurRadius: 5, color: Colors.black26),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}