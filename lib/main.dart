import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/movie_detail_screen.dart';
import 'models/sample_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Detail App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
      ),
      home: const HomeScreen(),
      
      // XỬ LÝ DEEP-LINK TẠI ĐÂY
      onGenerateRoute: (settings) {
        // Kiểm tra xem hệ thống có yêu cầu mở một route dạng /movie/... không
        if (settings.name != null && settings.name!.startsWith('/movie/')) {
          // Cắt lấy phần ID phim từ đường dẫn (ví dụ: /movie/m1 -> m1)
          final String movieId = settings.name!.replaceFirst('/movie/', '');
          
          try {
            // Tìm phim khớp với ID trong dữ liệu mẫu
            final movie = mockMovies.firstWhere((m) => m.id == movieId);
            
            // Trả về màn hình chi tiết tương ứng
            return MaterialPageRoute(
              builder: (context) => MovieDetailScreen(movie: movie),
            );
          } catch (e) {
            // Nếu nhập sai ID, không tìm thấy phim thì đưa về màn hình Home
            return MaterialPageRoute(builder: (context) => const HomeScreen());
          }
        }
        // Trả về null để Flutter xử lý các route bình thường khác
        return null; 
      },
    );
  }
}