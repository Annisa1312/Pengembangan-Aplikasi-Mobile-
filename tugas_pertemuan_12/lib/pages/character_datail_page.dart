import 'package:flutter/material.dart';
import 'package:tugas_pertemuan_12/models/character.dart';

class CharacterDetailPage extends StatelessWidget {
  final Character character;

  const CharacterDetailPage({
    super.key,
    required this.character,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            // ===== GAMBAR UTAMA =====
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        character.image,
                        width: double.infinity,
                        height: 320,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // ===== NAMA =====
            Text(
              character.name.toUpperCase(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 20),

            _infoCard(
              title: "ID Pokémon",
              value: character.id.toString(),
              titleColor: Colors.red,
            ),

            _infoCard(
              title: "Type",
              value: character.types.join(', '),
              titleColor: Colors.orange,
            ),

            _infoCard(
              title: "Height",
              value: character.height.toString(),
              titleColor: Colors.blue,
            ),

            _infoCard(
              title: "Weight",
              value: character.weight.toString(),
              titleColor: Colors.green,
            ),

            // ===== PENJELASAN KHUSUS =====
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Penjelasan Pokémon",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _generateDescription(),
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ===== GENERATE DESKRIPSI DINAMIS =====
  String _generateDescription() {
    return "${character.name.toUpperCase()} merupakan Pokémon dengan tipe "
        "${character.types.join(', ')}. Pokémon ini memiliki tinggi "
        "${character.height} dan berat ${character.weight}, yang menunjukkan "
        "karakteristik fisiknya dalam dunia Pokémon. Berdasarkan tipenya, "
        "${character.name} memiliki kemampuan yang sesuai dengan elemen "
        "${character.types.join(', ')} dan sering digunakan dalam pertarungan "
        "untuk memanfaatkan keunggulan tersebut. Informasi ini diperoleh dari "
        "PokéAPI yang menyediakan data Pokémon secara lengkap dan terpercaya.";
  }

  // ===== CARD INFO =====
  Widget _infoCard({
    required String title,
    required String value,
    required Color titleColor,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
