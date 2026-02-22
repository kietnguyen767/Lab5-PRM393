import 'package:flutter/material.dart';
import '../models/sample_data.dart';
import 'movie_detail_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({Key? key}) : super(key: key);

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    // Lọc ra danh sách các phim nằm trong danh sách yêu thích
    final favoriteMovies = mockMovies.where((movie) => favoriteMovieIds.contains(movie.id)).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Phim Yêu Thích'),
        backgroundColor: Colors.redAccent,
      ),
      body: favoriteMovies.isEmpty
          ? const Center(
              child: Text(
                'Bạn chưa có bộ phim yêu thích nào.',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: favoriteMovies.length,
              itemBuilder: (context, index) {
                final movie = favoriteMovies[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    leading: Image.network(movie.posterUrl, width: 50, fit: BoxFit.cover),
                    title: Text(movie.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('Đánh giá: ${movie.rating} ⭐'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      // Mở màn hình chi tiết, sau khi quay lại thì làm mới giao diện
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MovieDetailScreen(movie: movie)),
                      ).then((_) => setState(() {})); 
                    },
                  ),
                );
              },
            ),
    );
  }
}