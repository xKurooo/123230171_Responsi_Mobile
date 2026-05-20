import 'package:hive/hive.dart';
import '../models/anime_model.dart';
import '../models/favorite_anime_model.dart';

class FavoriteService {
  static const String _boxName = 'favoriteAnimeBox';

  static Future<Box<FavoriteAnime>> openBox() async {
    if (!Hive.isBoxOpen(_boxName)) {
      return await Hive.openBox<FavoriteAnime>(_boxName);
    }
    return Hive.box<FavoriteAnime>(_boxName);
  }

  static Future<List<FavoriteAnime>> getFavorites() async {
    final box = await openBox();
    return box.values.toList();
  }

  static Future<int> getFavoriteCount() async {
    final box = await openBox();
    return box.length;
  }

  static Future<bool> isFavorite(String animeId) async {
    final box = await openBox();
    return box.containsKey(animeId);
  }

  static Future<void> addFavorite(Anime anime) async {
    final box = await openBox();
    await box.put(anime.id, FavoriteAnime.fromAnime(anime));
  }

  static Future<void> removeFavorite(String animeId) async {
    final box = await openBox();
    await box.delete(animeId);
  }
}
