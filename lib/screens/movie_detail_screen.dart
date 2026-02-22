import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../models/sample_data.dart'; // Bắt buộc import để dùng biến favoriteMovieIds

class MovieDetailScreen extends StatefulWidget {
  final Movie movie;

  const MovieDetailScreen({Key? key, required this.movie}) : super(key: key);

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  @override
  Widget build(BuildContext context) {
    // Lấy trạng thái yêu thích hiện tại từ danh sách toàn cục
    bool isFavorite = favoriteMovieIds.contains(widget.movie.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.movie.title),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Hero Banner với Gradient
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Hero(
                  tag: widget.movie.id,
                  child: Image.network(
                    widget.movie.posterUrl,
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. Tiêu đề
                  Text(
                    widget.movie.title,
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  
                  // 3. Thể loại (Genres)
                  Wrap(
                    spacing: 8.0,
                    children: widget.movie.genres.map((genre) {
                      return Chip(
                        label: Text(genre),
                        backgroundColor: Colors.blueGrey.shade100,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),

                  // 4. Các nút hành động
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          IconButton(
                            // Hiển thị icon dựa trên biến isFavorite
                            icon: Icon(
                              isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: isFavorite ? Colors.red : Colors.grey,
                            ),
                            iconSize: 32,
                            onPressed: () {
                              // Cập nhật giao diện và lưu trữ ID phim
                              setState(() {
                                if (isFavorite) {
                                  favoriteMovieIds.remove(widget.movie.id); // Bỏ thích
                                } else {
                                  favoriteMovieIds.add(widget.movie.id); // Thêm vào yêu thích
                                }
                              });
                            },
                          ),
                          const Text('Favorite'),
                        ],
                      ),
                      Column(
                        children: [
                          IconButton(icon: const Icon(Icons.star_border, size: 32), onPressed: () {}),
                          const Text('Rate'),
                        ],
                      ),
                      Column(
                        children: [
                          IconButton(icon: const Icon(Icons.share, size: 32), onPressed: () {}),
                          const Text('Share'),
                        ],
                      ),
                    ],
                  ),
                  const Divider(height: 32, thickness: 1),

                  // 5. Nội dung tóm tắt
                  const Text(
                    'Tổng quan (Overview):',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.movie.overview,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 16),

                  // 6. Danh sách Trailer
                  const Text(
                        'Trailers:',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.movie.trailers.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: const Icon(Icons.play_circle_fill, color: Colors.red, size: 40),
                        title: Text(widget.movie.trailers[index]),
                        onTap: () {},
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}