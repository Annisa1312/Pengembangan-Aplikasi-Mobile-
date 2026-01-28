import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tugas_pertemuan_12/models/character.dart';

class CharacterService {
  static const String baseUrl =
      'https://pokeapi.co/api/v2/pokemon?limit=20';

  Future<List<Character>> fetchCharacters() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['results'];

      List<Character> characters = [];

      for (var item in results) {
        final detailResponse =
            await http.get(Uri.parse(item['url']));
        final detailData = json.decode(detailResponse.body);

        characters.add(Character.fromJson(detailData));
      }

      return characters;
    } else {
      throw Exception('Gagal mengambil data Pokémon');
    }
  }
}
