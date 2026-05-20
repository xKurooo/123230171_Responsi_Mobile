class Anime {
  final String id;
  final String title;
  final String posterImage;
  final String coverImage;
  final String ageRating;
  final int? episodeCount;
  final String rating;
  final String synopsis;

  Anime({
    required this.id,
    required this.title,
    required this.posterImage,
    required this.coverImage,
    required this.ageRating,
    required this.episodeCount,
    required this.rating,
    required this.synopsis,
  });

  factory Anime.fromJson(Map<String, dynamic> json) {
    final attributes = json['attributes'] as Map<String, dynamic>? ?? {};
    final titles = attributes['titles'] as Map<String, dynamic>? ?? {};

    return Anime(
      id: json['id']?.toString() ?? '',
      title:
          titles['en_jp']?.toString() ??
          attributes['canonicalTitle']?.toString() ??
          'Tanpa Judul',
      posterImage: _imageUrl(attributes['posterImage'], [
        'medium',
        'large',
        'small',
        'original',
      ]),
      coverImage: _imageUrl(attributes['coverImage'], [
        'large',
        'original',
        'small',
        'tiny',
      ]),
      ageRating: attributes['ageRating']?.toString() ?? '-',
      episodeCount: attributes['episodeCount'] as int?,
      rating: attributes['averageRating']?.toString() ?? '-',
      synopsis:
          attributes['synopsis']?.toString() ?? 'Sinopsis belum tersedia.',
    );
  }

  static String _imageUrl(dynamic images, List<String> keys) {
    if (images is Map<String, dynamic>) {
      for (final key in keys) {
        final value = images[key];
        if (value != null && value.toString().isNotEmpty) {
          return value.toString();
        }
      }
    }
    return '';
  }

  String get episodeText {
    return episodeCount == null ? '-' : '$episodeCount eps';
  }

  String get coverOrPoster {
    return coverImage.isNotEmpty ? coverImage : posterImage;
  }
}
