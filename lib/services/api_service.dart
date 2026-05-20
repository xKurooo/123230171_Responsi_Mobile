import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/anime_model.dart';

class ApiService {
  static const String _animeListUrl =
      'https://kitsu.io/api/edge/anime/?page[limit]=20&page[offset]=0';
  static const String _animeDetailUrl = 'https://kitsu.io/api/edge/anime';

  static Future<List<Anime>> fetchAnimeList() async {
    final response = await http.get(Uri.parse(_animeListUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final animeJson = data['data'] as List<dynamic>;
      return animeJson
          .map((json) => Anime.fromJson(json as Map<String, dynamic>))
          .toList();
    }

    throw Exception('Gagal memuat anime');
  }

  static Future<Anime> fetchAnimeDetail(String id) async {
    final response = await http.get(Uri.parse('$_animeDetailUrl/$id'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Anime.fromJson(data['data'] as Map<String, dynamic>);
    }

    throw Exception('Gagal memuat detail anime');
  }
}
