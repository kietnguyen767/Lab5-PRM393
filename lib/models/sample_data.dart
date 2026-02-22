import 'movie.dart';

// Biến toàn cục để lưu danh sách phim yêu thích
Set<String> favoriteMovieIds = {};

// Dữ liệu mẫu tĩnh (Mock Data)
final List<Movie> mockMovies = [
  Movie(
    id: 'm1',
    title: 'Inception',
    posterUrl: 'https://image.tmdb.org/t/p/w500/9gk7adHYeDvHkCSEqAvQNLV5Uge.jpg',
    rating: 8.8,
    overview: 'Một tên trộm đánh cắp bí mật của công ty thông qua việc sử dụng công nghệ chia sẻ giấc mơ. Nhiệm vụ cuối cùng của anh ta là cấy ghép một ý tưởng vào tâm trí của một CEO.',
    genres: ['Hành động', 'Khoa học viễn tưởng', 'Giật gân'],
    trailers: ['Trailer 1: Teaser', 'Trailer 2: Official Trailer'], 
  ),
  Movie(
    id: 'm2',
    title: 'Interstellar',
    posterUrl: 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
    rating: 8.6,
    overview: 'Một nhóm các nhà thám hiểm du hành qua một lỗ sâu vũ trụ trong không gian với nỗ lực đảm bảo sự sống còn của nhân loại trên một hành tinh mới.',
    genres: ['Phiêu lưu', 'Chính kịch', 'Khoa học viễn tưởng'],
    trailers: ['Trailer 1: Official Teaser', 'Trailer 2: Theatrical Trailer'],
  ),
  // --- BẮT ĐẦU 5 PHIM MỚI THÊM VÀO ---
  Movie(
    id: 'm3',
    title: 'The Dark Knight',
    posterUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSPl6QU-Z9yGgJuUC3uBBwzYIZ7moLe3OPvlQ&s',
    rating: 9.0,
    overview: 'Khi mối đe dọa được gọi là Joker tàn phá và gieo rắc sự hỗn loạn cho người dân Gotham, Batman phải chấp nhận một trong những bài kiểm tra tâm lý và thể chất lớn nhất về khả năng chống lại sự bất công.',
    genres: ['Hành động', 'Tội phạm', 'Chính kịch'],
    trailers: ['Trailer 1: Teaser', 'Trailer 2: Main Trailer'],
  ),
  Movie(
    id: 'm4',
    title: 'Avengers: Endgame',
    posterUrl: 'https://nld.mediacdn.vn/zoom/700_438/2019/4/25/3515432-endgamedek-15561710302491765206118.jpg',
    rating: 8.4,
    overview: 'Sau những sự kiện tàn khốc của Avengers: Infinity War, vũ trụ đang chìm trong đống đổ nát. Với sự giúp đỡ của các đồng minh còn lại, các Avengers tập hợp một lần nữa để đảo ngược hành động của Thanos.',
    genres: ['Hành động', 'Khoa học viễn tưởng', 'Phiêu lưu'],
    trailers: ['Trailer 1: Official Trailer', 'Trailer 2: Special Look'],
  ),
  Movie(
    id: 'm5',
    title: 'Spider-Man: No Way Home',
    posterUrl: 'https://cdn.tienphong.vn/images/a6bf4f60924201126af6849ca45a398063f01c6b3b033c49d203d3981a321707e2ce4925e736aa4be42046869a99e88f158fa589727054425441f826932bb03e1ca57dd6ecdb4618ac81e01dd5a2f11b/spider-man-no-way-home-8-2232.jpg',
    rating: 8.0,
    overview: 'Với việc danh tính của Người Nhện giờ đã được tiết lộ, Peter nhờ Doctor Strange giúp đỡ. Khi một câu thần chú đi sai hướng, những kẻ thù nguy hiểm từ các thế giới khác bắt đầu xuất hiện.',
    genres: ['Hành động', 'Phiêu lưu', 'Giả tưởng'],
    trailers: ['Trailer 1: Teaser Trailer', 'Trailer 2: Official Trailer'],
  ),
  Movie(
    id: 'm6',
    title: 'Avatar: The Way of Water',
    posterUrl: 'https://i.ytimg.com/vi/d9MyW72ELq0/maxresdefault.jpg',
    rating: 7.6,
    overview: 'Lấy bối cảnh hơn một thập kỷ sau các sự kiện của phần phim đầu tiên, câu chuyện kể về gia đình Sully, những rắc rối theo sau họ và những trận chiến họ phải chiến đấu để sống sót.',
    genres: ['Khoa học viễn tưởng', 'Phiêu lưu', 'Hành động'],
    trailers: ['Trailer 1: Teaser', 'Trailer 2: Official Trailer'],
  ),
  Movie(
    id: 'm7',
    title: 'The Matrix',
    posterUrl: 'https://image.tmdb.org/t/p/w500/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg',
    rating: 8.7,
    overview: 'Một hacker máy tính biết được từ những phiến quân bí ẩn về bản chất thực sự của thực tại mà anh ta đang sống và vai trò của anh ta trong cuộc chiến chống lại những người điều khiển nó.',
    genres: ['Khoa học viễn tưởng', 'Hành động'],
    trailers: ['Trailer 1: Theatrical Trailer', 'Trailer 2: TV Spot'],
  ),
];