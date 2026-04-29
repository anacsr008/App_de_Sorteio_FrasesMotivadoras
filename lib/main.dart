import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color.fromARGB(255, 233, 30, 128),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 233, 30, 152)),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Color.fromARGB(221, 252, 60, 146),
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      home: const FrasesApp(),
    ),
  );
}

class FrasesApp extends StatefulWidget {
  const FrasesApp({super.key});

  @override
  State<FrasesApp> createState() => _FrasesAppState();
}

class _FrasesAppState extends State<FrasesApp> {

  
  final List<String> _frases = [
    "Não importa que você vá devagar, contanto que você não pare.",
    "Coragem é saber o que não temer.",
    "Não é a carga que o derruba, mas a maneira como você a carrega.",
    "A felicidade não é algo pronto. Ela é feita das suas próprias ações.",
    "Cada segundo é tempo para mudar tudo para sempre.",
    "A paz vem de dentro de você mesmo. Não a procure à sua volta.",
    "Sua produtividade não define o seu valor.",
    "Persista! Se fosse fácil, qualquer um conseguiria.",
    "Faça hoje o que o seu 'eu' do futuro vá agradecer.",
    "O melhor momento para plantar uma árvore foi há 20 anos. O segundo melhor é agora."
  ];

  final Random _random = Random();

  String _fraseExibida = "Clique no botão para receber uma dose de inspiração! ✨";

  static const Color _rosaForte = Color.fromARGB(255, 255, 49, 162);
  static const Color _rosaClaro = Color(0xFFFFF0F5); // LavenderBlush
  static const Color _rosaMedio = Color(0xFFFFC1E3);

  void _sortearFrase() {
    setState(() {
      _fraseExibida = _frases[_random.nextInt(_frases.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _rosaClaro,
      appBar: AppBar(
        title: const Text('Inspiração do Dia 🌸'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.network(
                'card_foto.jpg',
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 200,
                  color: _rosaMedio,
                  child: const Center(
                    child: Icon(Icons.favorite, size: 80, color: Colors.white),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Card da Frase
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 233, 30, 148).withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Text(
                _fraseExibida,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontStyle: FontStyle.italic,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 40),

            ElevatedButton.icon(
              onPressed: _sortearFrase,
              icon: const Icon(Icons.auto_awesome),
              label: const Text(
                'NOVA FRASE',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _rosaForte,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 20),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}