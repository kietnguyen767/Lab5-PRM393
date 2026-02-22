Rất hoan nghênh tinh thần học hỏi của bạn! Việc hiểu rõ "tại sao" và "làm thế nào" hệ thống hoạt động thực sự quan trọng hơn rất nhiều so với việc chỉ nhìn vào các dòng mã. Điều này chứng tỏ bạn đang tư duy như một kỹ sư phần mềm thực thụ.

Dưới đây là tài liệu giải thích chi tiết về **cách chúng ta đã giải quyết từng vấn đề kỹ thuật** trong dự án Lab 5 này:

---

### 1. Vấn đề: Cấu trúc và Quản lý Dữ liệu

* **Thử thách:** Làm sao để ứng dụng hiểu được một "bộ phim" bao gồm những thông tin gì (tên, ảnh, thể loại...) và lấy dữ liệu từ đâu khi không có API?
* **Giải pháp:** * **Tạo Khuôn mẫu (Model):** Chúng ta định nghĩa một lớp `Movie` đóng vai trò như một "bản thiết kế". Nó quy định rõ ràng rằng mỗi bộ phim bắt buộc phải có ID, tiêu đề, đường dẫn ảnh, điểm số, v.v.
* **Dữ liệu giả lập (Mock Data):** Chúng ta tạo ra một danh sách cố định (tĩnh) chứa các đối tượng `Movie` này. Cách này giúp ta có dữ liệu để thiết kế giao diện (UI) ngay lập tức mà không cần chờ đợi kết nối mạng hay xây dựng máy chủ (backend).



### 2. Vấn đề: Hiển thị Danh sách và Cuộn mượt mà

* **Thử thách:** Nếu danh sách phim có hàng trăm bộ phim, việc tải toàn bộ chúng lên màn hình cùng lúc sẽ làm tràn bộ nhớ và giật lag ứng dụng.
* **Giải pháp:** * **Sử dụng `ListView.builder`:** Thay vì vẽ tất cả, thành phần này hoạt động theo cơ chế "lười biếng" (lazy loading). Nó chỉ vẽ (render) những bộ phim đang thực sự hiển thị trên màn hình của người dùng. Khi bạn cuộn xuống, các phim bên trên bị hủy và các phim bên dưới mới được tạo ra.
* **Bảo vệ màn hình nhỏ:** Ở màn hình chi tiết, vì nội dung (tóm tắt, trailer) có thể rất dài, chúng ta bọc toàn bộ trong `SingleChildScrollView` để người dùng có thể cuộn xuống, tránh lỗi cảnh báo sọc vàng đen (Overflow) trứ danh của Flutter.



### 3. Vấn đề: Thiết kế Giao diện Phức tạp (Hero Banner & Thẻ Thể loại)

* **Thử thách:** Làm sao để chữ hiển thị rõ ràng trên nền ảnh poster (Hero Banner) và làm sao để danh sách thể loại không bị tràn ngang màn hình?
* **Giải pháp:**
* **Hiệu ứng lớp phủ (Overlay):** Dùng `Stack` để xếp chồng các thành phần lên nhau theo trục Z. Ta đặt ảnh poster ở dưới cùng, sau đó đắp một lớp `Container` có màu Gradient (chuyển từ trong suốt sang đen) lên phần đáy ảnh. Nhờ vậy, phần chữ màu trắng đè lên trên sẽ luôn dễ đọc dù ảnh có sáng đến đâu.
* **Tự động xuống dòng:** Dùng `Wrap` thay vì `Row` để chứa các thẻ thể loại (`Chip`). `Wrap` rất thông minh, nếu các thẻ sắp xếp hết chiều ngang của màn hình, nó sẽ tự động đẩy thẻ tiếp theo xuống dòng mới.



### 4. Vấn đề: Điều hướng và Truyền dữ liệu

* **Thử thách:** Làm sao để khi bấm vào phim A, ứng dụng chuyển sang trang mới và biết chính xác phải hiển thị thông tin của phim A (chứ không phải phim B)?
* **Giải pháp:**
* **Ngăn xếp Điều hướng (Navigation Stack):** Sử dụng `Navigator.push`. Trong Flutter, các màn hình hoạt động như một chồng đĩa. Khi bạn gọi lệnh này, Flutter sẽ "đặt" màn hình Chi tiết lên trên cùng của màn hình Chính. Nút "Back" đơn giản là lấy cái đĩa trên cùng ra (gọi là `pop`).
* **Truyền tham số:** Khi tạo ra màn hình Chi tiết mới, chúng ta gói luôn đối tượng `Movie` (phim A) mà người dùng vừa chọn vào bên trong hàm khởi tạo (constructor) của màn hình đó.



### 5. Vấn đề: Quản lý Trạng thái Yêu thích Toàn cục (Global State)

* **Thử thách:** Ban đầu, khi bấm nút "Thả tim" ở màn hình chi tiết, tim đổi màu đỏ. Nhưng khi thoát ra và vào lại, tim lại mất màu.
* **Giải pháp:**
* **Lưu trữ Toàn cục:** Trạng thái lưu ngay bên trong màn hình chi tiết sẽ bị hủy khi màn hình đó bị đóng (`pop`). Do đó, chúng ta tạo một danh sách `Set` (để tránh trùng lặp) nằm ở một tệp riêng (`sample_data.dart`) để lưu ID của các phim được yêu thích. Dữ liệu này tồn tại xuyên suốt quá trình ứng dụng chạy.
* **Làm mới giao diện (Refresh):** Khi người dùng từ màn hình Chi tiết quay lại màn hình Chính, chúng ta dùng lệnh `.then((_) => setState(() {}))` để báo cho màn hình Chính biết rằng: "Hãy vẽ lại giao diện đi, có thể dữ liệu yêu thích vừa bị thay đổi đấy!".



### 6. Vấn đề: Tính năng Tìm kiếm và Lọc

* **Thử thách:** Làm sao để cập nhật danh sách phim ngay khi người dùng gõ phím hoặc chọn thể loại?
* **Giải pháp:**
* **Hai danh sách song song:** Chúng ta duy trì hai danh sách: một danh sách Gốc (không bao giờ đổi) và một danh sách Hiển thị (thay đổi liên tục).
* **Lọc dữ liệu:** Mỗi khi người dùng gõ chữ hoặc chọn bộ lọc, chúng ta chạy một hàm kiểm tra. Hàm này lấy danh sách Gốc, dùng lệnh `.where()` để giữ lại những phim có tên chứa từ khóa (so khớp chữ) HOẶC có chứa thể loại được chọn. Kết quả sẽ được gán cho danh sách Hiển thị và gọi `setState()` để cập nhật lên màn hình.



### 7. Vấn đề: Xử lý Deep-link (Liên kết sâu)

* **Thử thách:** Yêu cầu nâng cao đòi hỏi ứng dụng có thể mở trực tiếp một bộ phim nếu có một đường dẫn URL truyền vào (ví dụ: `/movie/m1`).
* **Giải pháp:**
* **Người gác cổng `onGenerateRoute`:** Thay vì định nghĩa các tuyến đường tĩnh (chết), chúng ta thiết lập một hàm bắt (intercept) mọi yêu cầu chuyển trang tại cấp cao nhất (`MaterialApp`).
* **Cắt chuỗi và Khớp dữ liệu:** Khi hàm này nhận thấy một đường dẫn lạ bắt đầu bằng `/movie/`, nó sẽ lấy phần đuôi (ID) ra, chạy vào danh sách Gốc để tìm bộ phim có ID tương ứng, và cuối cùng tự động tạo lệnh điều hướng thẳng đến màn hình Chi tiết của bộ phim đó.



---
lib/
├── models/
│   ├── movie.dart              # Định nghĩa lớp Movie
│   └── sample_data.dart        # Dữ liệu tĩnh và biến toàn cục
├── screens/
│   ├── favorite_screen.dart    # Màn hình danh sách phim yêu thích
│   ├── home_screen.dart        # Màn hình chính (Danh sách phim, tìm kiếm, lọc)
│   └── movie_detail_screen.dart# Màn hình chi tiết phim
└── main.dart                   # Điểm khởi chạy & cấu hình Deep-link