import 'package:flutter/material.dart';
import 'package:tugas_pertemuan_12/models/character.dart';
import 'package:tugas_pertemuan_12/pages/character_datail_page.dart';

class CharacterCard extends StatelessWidget {
  final Character character;

  const CharacterCard({
    super.key,
    required this.character,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 4,
      child: ListTile(
        leading: Image.network(
          character.image,
          width: 60,
          height: 60,
        ),
        title: Text(
          character.name.toUpperCase(),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          "Type: ${character.types.join(', ')}",
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  CharacterDetailPage(character: character),
            ),
          );
        },
      ),
    );
  }
}
