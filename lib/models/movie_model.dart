class Movie {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String backdropUrl;
  final List<String> genres;
  final double rating;
  final int year;
  final String director;
  final List<String> cast;
  final Duration duration;
  final String ageRating;
  final bool isTrending;

  Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.backdropUrl,
    required this.genres,
    required this.rating,
    required this.year,
    required this.director,
    required this.cast,
    required this.duration,
    required this.ageRating,
    this.isTrending = false,
  });

  String get formattedDuration {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    return '${hours}h ${minutes}m';
  }
}