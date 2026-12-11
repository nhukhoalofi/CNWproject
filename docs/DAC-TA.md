# Đặc tả và nghiệm thu website giới thiệu DUT

## Vai trò và quyền truy cập

**Guest** là người chưa đăng nhập. **User** là tài khoản đăng ký thông thường. **Admin** có các quyền của User và quyền quản trị danh mục ngành, tin tức. Quyền được xác định từ tài khoản trong phiên phía máy chủ. Thanh điều hướng hiển thị tác vụ phù hợp với quyền. Filter kiểm tra quyền trước Servlet, kể cả khi gọi trực tiếp URL.

| Thao tác | Guest | User | Admin |
|---|:---:|:---:|:---:|
| Xem trang chủ, giới thiệu, sinh viên, cơ sở vật chất và liên hệ | ✓ | ✓ | ✓ |
| Xem danh sách khoa, ngành và chi tiết ngành | ✓ | ✓ | ✓ |
| Tìm theo tên hoặc mã, lọc theo khoa | ✓ | ✓ | ✓ |
| Mở và gửi biểu mẫu đăng ký, đăng nhập | ✓ | — | — |
| Đăng xuất | — | ✓ | ✓ |
| Xem, lưu và bỏ lưu ngành trong danh sách của mình | — | ✓ | ✓ |
| Mở danh sách quản trị và tìm kiếm ngành | — | — | ✓ |
| Thêm ngành | — | — | ✓ |
| Sửa ngành | — | — | ✓ |
| Xóa ngành | — | — | ✓ |
| Xem tin đã xuất bản | ✓ | ✓ | ✓ |
| Tìm, lọc, tạo nháp và sửa tin trong khu quản trị | — | — | ✓ |
| Xuất bản và gỡ tin | — | — | ✓ |

Guest mở trang lưu ngành hoặc trang quản trị được đưa đến đăng nhập. User mở trang quản trị nhận mã `403`. User hay Admin mở trang đăng nhập hoặc đăng ký được đưa về trang chủ. Các yêu cầu ghi dùng POST và cần token CSRF của phiên. Sau một thao tác ghi thành công, Servlet điều hướng để tải lại trang bằng GET.

## Trang và tiêu chí nghiệm thu

| Trang | URL | Điều kiện đạt | Kết quả |
|---|---|---|:---:|
| Trang chủ | `/` | Hiện ảnh khuôn viên, mô tả tổng quan và ngành được Admin đánh dấu nổi bật. Bấm một ngành mở đúng trang chi tiết. | Đạt |
| Tin tức | `/news` và `/news/article?slug=…` | Hiện danh sách tin theo ngày đăng, mở bài với ảnh và nội dung ngay trên website. Mã bài không tồn tại trả `404`. | Đạt |
| Giới thiệu | `/about`, `/about/history`, `/about/mission`, `/about/accreditation` | Bốn trang riêng về tổng quan, lịch sử, định hướng giáo dục và kiểm định cấp trường, cấp chương trình. | Đạt |
| Khoa đào tạo | `/departments` | Hiển thị 9 khoa chuyên môn. Liên kết ngành mở bộ lọc nội bộ và có đường dẫn riêng đến các đơn vị của trường. | Đạt |
| Ngành đào tạo | `/majors` | Hiển thị 49 mã xét tuyển 2026 và điểm chuẩn kỳ thi THPT. Kết hợp được tra cứu và lọc theo khoa. | Đạt |
| Chi tiết ngành | `/major?id=…&cohort=…` | Hiện điểm chuẩn theo phương thức và khung đủ mọi học kỳ. Chọn khóa để xem phiên bản Cử nhân, Kỹ sư hoặc chuyên ngành có công bố. Mã sai trả `400`, mục không có dữ liệu trả `404`. | Đạt |
| Sinh viên | `/students/union`, `/students/clubs`, `/students/activities` | Ba trang công khai về Đoàn–Hội, các câu lạc bộ tiêu biểu và hoạt động sinh viên. Ảnh và biểu trưng được lưu trong đồ án. | Đạt |
| Khuôn viên | `/facilities`, `/facilities/map`, `/facilities/gallery`, `/facilities/library`, `/facilities/labs` | Năm trang riêng. Điểm trên sơ đồ mở trang và vị trí mô tả đúng khu. | Đạt |
| Liên hệ | `/contact` | Hiện địa chỉ, số điện thoại và địa chỉ email. | Đạt |
| Ngành học quan tâm | `/favorites` | Danh sách cá nhân của User hoặc Admin. Có trạng thái trống và thao tác bỏ lưu. | Đạt |
| Quản trị | `/admin/majors` | Admin tìm kiếm ngành, mở biểu mẫu thêm/sửa và xác nhận trước khi xóa. Thay đổi có hiệu lực trên danh mục công khai. | Đạt |
| Quản trị tin tức | `/admin/news` | Admin tạo nháp, chỉnh sửa, lọc theo trạng thái, xuất bản và gỡ tin. Trang chủ và danh sách công khai chỉ lấy tin đã xuất bản. | Đạt |
| Đăng ký và đăng nhập | `/register` và `/login` | Guest tạo tài khoản, đăng nhập với tài khoản hợp lệ và được báo khi dữ liệu nhập không hợp lệ. | Đạt |

## Luồng nghiệp vụ

### Đăng ký và quản lý phiên

1. Guest nhập họ tên từ 2 đến 100 ký tự, email tối đa 254 ký tự, mật khẩu từ 8 đến 128 ký tự và xác nhận mật khẩu. Máy chủ bỏ khoảng trắng đầu cuối của email, chuyển email về chữ thường và đối chiếu mật khẩu xác nhận. Dữ liệu sai trả `400`. Email đã tồn tại trả `409`, kể cả khi hai yêu cầu đăng ký trùng email đến đồng thời.
2. Mật khẩu được băm bằng PBKDF2-HMAC-SHA256 với 600.000 vòng và salt ngẫu nhiên cho từng tài khoản. Sau khi đăng ký, khách có thể dùng email và mật khẩu vừa tạo để đăng nhập. Vai trò của tài khoản mới là `USER`. Người quản lý cơ sở dữ liệu cấp quyền Admin theo hướng dẫn trong [README](../README.md).
3. Khi đăng nhập thành công, máy chủ đổi mã phiên và token biểu mẫu, lưu thông tin tài khoản vào phiên và chuyển về trang chủ. Thông báo sai thông tin đăng nhập áp dụng chung cho email và mật khẩu. Khi đăng xuất, máy chủ hủy phiên. Phiên tự hết hạn sau 30 phút không hoạt động.

### Tìm kiếm và lưu ngành quan tâm

1. Người dùng tra cứu theo một phần tên hoặc mã ngành, chọn khoa hoặc phối hợp hai điều kiện. Tìm kiếm hỗ trợ tên tiếng Việt có dấu và không dấu, với từ khóa tối đa 100 ký tự. DAO gắn tham số truy vấn qua `PreparedStatement`. Kết quả hiển thị tên khoa và liên kết tới chi tiết của từng ngành.
2. Từ trang chi tiết, User hoặc Admin gửi yêu cầu lưu. Máy chủ lấy ID tài khoản từ phiên và kiểm tra ngành tồn tại. Khóa chính ghép `(account_id, major_id)` giữ tối đa một mục cho mỗi cặp tài khoản và ngành kể cả khi gửi lại thao tác lưu.
3. Danh sách quan tâm truy vấn theo ID của tài khoản trong phiên. Bỏ lưu chỉ tác động đến bản ghi của chính tài khoản đó. Khi Admin xóa một ngành, khóa ngoại xóa các liên kết quan tâm đến ngành đó.

### Quản trị ngành

1. Admin mở danh sách quản trị, tìm ngành theo tên hoặc mã và có thể lọc theo khoa.
2. Admin thêm hoặc sửa mã, tên, khoa, tóm tắt, chương trình, kiến thức, cơ hội nghề nghiệp và trạng thái nổi bật. BO kiểm tra trường bắt buộc và khoa tồn tại. Mã tối đa 20 ký tự, bắt đầu bằng chữ hoặc số và có thể chứa `.`, `_` và `-`. Tên tối đa 150 ký tự, tóm tắt tối đa 500 ký tự, mỗi mục nội dung dài tối đa 4.000 ký tự. Mã ngành được lưu ở dạng chữ hoa và mã trùng trả `409`. Nếu dữ liệu biểu mẫu sai, trang giữ giá trị đã nhập để sửa. ID đã bị xóa hoặc không tồn tại trả `404`.
3. Admin chọn xóa và xác nhận. Máy chủ xử lý POST theo ID và kiểm tra quyền cùng token trong phiên. Danh mục, trang chi tiết và danh sách quan tâm phản ánh việc xóa sau khi thao tác thành công.

### Biên tập và xuất bản tin tức

1. Admin nhập tiêu đề, chuyên mục, tóm tắt, nội dung, ảnh, mô tả ảnh và nguồn tin. Mỗi bài có một mã đường dẫn duy nhất, được giữ khi đổi tiêu đề. Lưu lần đầu tạo bản nháp.
2. Xuất bản đưa bài vào trang Tin tức và cho phép đọc bằng đường dẫn công khai. Trang chủ hiển thị tối đa ba bài đã đăng mới nhất. Gỡ tin ẩn bài khỏi các trang công khai và giữ bản ghi trong khu quản trị để có thể đăng lại.
3. Máy chủ yêu cầu quyền Admin và token CSRF cho mọi thao tác ghi. Mỗi lần lưu, xuất bản hoặc gỡ đều kiểm tra phiên bản để tránh ghi đè thay đổi từ phiên làm việc khác.

## Luồng xử lý MVC

`Trình duyệt → Filter → Servlet → BO → DAO → cơ sở dữ liệu`

Servlet nhận kết quả, đưa dữ liệu vào request và chuyển tới JSP dưới `WEB-INF/views`. Các JSP dựng HTML bằng JSTL và mã hóa ký tự đặc biệt trong dữ liệu động. Guest không có bản ghi tài khoản riêng. Bảng `departments` có quan hệ một-nhiều với `majors`. Bảng `saved_majors` liên kết nhiều-nhiều giữa `accounts` và `majors`.

Bảng `curriculum_programs` liên kết mỗi phiên bản khung đào tạo với mục tuyển sinh. Bảng `curriculum_courses` lưu học phần theo mã chương trình và học kỳ. DAO lấy dữ liệu theo ID ngành, nhóm học phần trước khi chuyển sang JSP. Khi Admin thêm mục chưa có dữ liệu cấu trúc, trang chi tiết hiển thị mô tả chương trình do Admin nhập. Khi Admin xóa ngành, khóa ngoại xóa các khung và học phần thuộc ngành đó.

Bảng `admission_scores` lưu điểm theo ngành, năm và phương thức. Danh mục và chi tiết lấy kết quả của năm gần nhất đã nạp. Các bảng khung đào tạo chỉ được hiển thị khi có học phần cho đủ các học kỳ theo số kỳ trong dữ liệu nguồn.

## Kiểm tra lại

Bộ kiểm thử `tests/smoke.py` kiểm tra các trang qua HTTP với cookie riêng cho Guest, hai User và Admin. Kịch bản đi qua đăng ký, đăng nhập, tìm kiếm, lọc, lưu hai lần, cô lập danh sách cá nhân, thêm/sửa/xóa ngành và kiểm tra quyền theo URL. Kịch bản thử cả dữ liệu sai, yêu cầu thiếu token, bản ghi trùng và ngành đã xóa. Hướng dẫn chạy nằm trong [README](../README.md).

Ngày 11/12/2026, `mvn clean package` tạo WAR thành công. Đối chiếu ảnh đề bài, 9/9 trang và 9/9 dòng phân quyền đạt. Kiểm thử HTTP trên Tomcat 10.1.61 và MariaDB 10.4.32 xác nhận cả ba vai trò đều xem, tìm kiếm và lọc ngành được, cùng các quyền ghi và từ chối tương ứng. Các trang tải ảnh và CSS trên Chromium ở độ rộng 390 px và 1.440 px.
