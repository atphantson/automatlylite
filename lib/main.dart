import 'package:flutter/material.dart';
import 'package:window_size/window_size.dart';
import 'dart:io';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isLinux || Platform.isWindows || Platform.isMacOS) {
    // Taille initiale petite (juste le bouton)
    setWindowTitle('Mini POC');
    setWindowMinSize(const Size(150, 60));
    setWindowMaxSize(Size.infinite);
    setWindowFrame(const Rect.fromLTWH(100, 100, 150, 60));
  }

  runApp(const MiniPOC());
}

class MiniPOC extends StatelessWidget {
  const MiniPOC({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MiniPOCHome(),
    );
  }
}

class MiniPOCHome extends StatefulWidget {
  const MiniPOCHome({super.key});

  @override
  State<MiniPOCHome> createState() => _MiniPOCHomeState();
}

class _MiniPOCHomeState extends State<MiniPOCHome> {
  bool expanded = false;

  void _expandWindow() {
    setState(() {
      expanded = true;
    });

    if (Platform.isLinux || Platform.isWindows || Platform.isMacOS) {
      // Agrandir la fenêtre système à la taille de la liste
      setWindowFrame(const Rect.fromLTWH(100, 100, 300, 220));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          child: Center(
            child: expanded
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                          onPressed: () {}, child: const Text("Résumer ce mail")),
                      ElevatedButton(
                          onPressed: () {}, child: const Text("Répondre à tout")),
                      ElevatedButton(
                          onPressed: () {}, child: const Text("Proposer une réponse")),
                    ],
                  )
                : ElevatedButton(
                    onPressed: _expandWindow,
                    child: const Text("Options"),
                  ),
          ),
        ),
      ),
    );
  }
}
