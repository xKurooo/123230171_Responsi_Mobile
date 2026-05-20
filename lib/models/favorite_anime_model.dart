import 'package:hive/hive.dart';
import 'anime_model.dart';

class FavoriteAnime extends HiveObject {
  final String id;
  final String title;
  final String posterImage;
  final String rating;

  FavoriteAnime({
    required this.id,
    required this.title,
    required this.posterImage,
    required this.rating,
  });

  factory FavoriteAnime.fromAnime(Anime anime) {
    return FavoriteAnime(
      id: anime.id,
      title: anime.title,
      posterImage: anime.posterImage,
      rating: anime.rating,
    );
  }
}

class FavoriteAnimeAdapter extends TypeAdapter<FavoriteAnime> {
  @override
  final int typeId = 1;

  @override
  FavoriteAnime read(BinaryReader reader) {
    final fieldsCount = reader.readByte();
    final fields = <int, dynamic>{};
    for (var i = 0; i < fieldsCount; i++) {
      fields[reader.readByte()] = reader.read();
    }
    return FavoriteAnime(
      id: fields[0] as String,
      title: fields[1] as String,
      posterImage: fields[2] as String,
      rating: fields[3] as String,
    );
  }

  @override
  void write(BinaryWriter writer, FavoriteAnime obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.posterImage)
      ..writeByte(3)
      ..write(obj.rating);
  }
}
