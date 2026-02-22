// models/movie.dart
class Movie {
  final String id;
  final String title;
  final String posterUrl;
  final double rating;
  final String overview; // Đã đổi từ synopsis sang overview
  final List<String> genres;
  final List<String> trailers; // Đã thêm danh sách trailer

  Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.rating,
    required this.overview,
    required this.genres,
    required this.trailers,
  });
}