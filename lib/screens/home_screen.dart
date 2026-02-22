import 'package:flutter/material.dart';
import '../models/sample_data.dart';
import '../models/movie.dart'; 
import 'movie_detail_screen.dart';
import 'favorite_screen.dart'; // Đừng quên import màn hình mới

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Movie> filteredMovies = [];
  TextEditingController searchController = TextEditingController();
  
  // Biến lưu trạng thái lọc
  String searchQuery = '';
  String selectedGenre = 'Tất cả';
  List<String> allGenres = ['Tất cả'];

  @override
  void initState() {
    super.initState();
    filteredMovies = mockMovies;
    
    // Tự động trích xuất các thể loại có trong dữ liệu mẫu
    for (var movie in mockMovies) {
      for (var genre in movie.genres) {
        if (!allGenres.contains(genre)) {
          allGenres.add(genre);
        }
      }
    }
  }

  // Hàm áp dụng cả bộ lọc tìm kiếm và bộ lọc thể loại
  void applyFilters() {
    setState(() {
      filteredMovies = mockMovies.where((movie) {
        final matchesSearch = movie.title.toLowerCase().contains(searchQuery.toLowerCase());
        final matchesGenre = selectedGenre == 'Tất cả' || movie.genres.contains(selectedGenre);
        return matchesSearch && matchesGenre;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách Phim'),
        backgroundColor: Colors.blueGrey,
        actions: [
          // Thêm nút đi đến Màn hình Phim Yêu Thích
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavoriteScreen()),
              );
            },
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thanh tìm kiếm
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              onChanged: (value) {
                searchQuery = value;
                applyFilters();
              },
              decoration: InputDecoration(
                labelText: 'Tìm kiếm phim...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0)),
              ),
            ),
          ),
          
          // Bộ lọc Thể loại (Genre Filter)
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: allGenres.length,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              itemBuilder: (context, index) {
                final genre = allGenres[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(genre),
                    selected: selectedGenre == genre,
                    onSelected: (selected) {
                      if (selected) {
                        selectedGenre = genre;
                        applyFilters();
                      }
                    },
                  ),
                );
              },
            ),
          ),
          
          // Danh sách phim
          Expanded(
            child: ListView.builder(
              itemCount: filteredMovies.length,
              itemBuilder: (context, index) {
                final movie = filteredMovies[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                  child: ListTile(
                    leading: Hero(
                      tag: movie.id,
                      child: Image.network(movie.posterUrl, width: 50, fit: BoxFit.cover),
                    ),
                    title: Text(movie.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('Đánh giá: ${movie.rating} ⭐'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MovieDetailScreen(movie: movie)),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}