import 'package:flutter/material.dart';
import 'package:tugas_pertemuan_12/pages/character_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pokémon App',
      theme: ThemeData(primarySwatch: Colors.red),
      home: const CharacterPage(),
    );
  }
}
