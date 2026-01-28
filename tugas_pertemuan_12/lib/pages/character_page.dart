import 'package:flutter/material.dart';
import 'package:tugas_pertemuan_12/models/character.dart';
import 'package:tugas_pertemuan_12/services/character_service.dart';
import 'package:tugas_pertemuan_12/widgets/character_card.dart';

class CharacterPage extends StatelessWidget {
  const CharacterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final service = CharacterService();

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Pokémon')),
      body: FutureBuilder<List<Character>>(
        future: service.fetchCharacters(),
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          } else if (!snapshot.hasData ||
              snapshot.data!.isEmpty) {
            return const Center(
              child: Text('Data tidak tersedia'),
            );
          }

          final characters = snapshot.data!;

          return ListView.builder(
            itemCount: characters.length,
            itemBuilder: (context, index) {
              return CharacterCard(
                character: characters[index],
              );
            },
          );
        },
      ),
    );
  }
}
