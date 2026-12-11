# Cổng giới thiệu Trường Đại học Bách khoa, Đại học Đà Nẵng

Website đồ án JSP–Servlet theo MVC. Khách có thể tìm hiểu trường, duyệt thông tin khoa và tra cứu ngành. Tài khoản đã đăng nhập có danh sách ngành quan tâm riêng. Quản trị viên quản lý dữ liệu ngành hiển thị trên website.

## Chạy trên Windows

Cài JDK 17 trở lên, Maven 3.9, Tomcat 10.1 và MySQL 8.0.16 trở lên hoặc MariaDB 10.4 trở lên. Có thể dùng MariaDB và `mysql.exe` đi kèm XAMPP. Maven tải thư viện JSTL và JDBC khi đóng gói. [Tương thích Servlet 6.0 và JSP 3.1 của Tomcat 10.1](https://tomcat.apache.org/migration-10.1.html)

1. Bật dịch vụ MySQL hoặc MariaDB. Trong PowerShell, đứng tại thư mục chứa `pom.xml` và nạp SQL lần đầu. Với XAMPP, thay `mysql` bằng đường dẫn tới `mysql.exe` nếu lệnh chưa có trong `PATH`.

   ```powershell
   mysql --default-character-set=utf8mb4 -u root -p -e "source database/schema.sql"
   mysql --default-character-set=utf8mb4 -u root -p -e "source database/seed.sql"
   mysql --default-character-set=utf8mb4 -u root -p -e "source database/curricula-archive.sql"
   mysql --default-character-set=utf8mb4 -u root -p -e "source database/admission-scores-2026.sql"
   mysql --default-character-set=utf8mb4 -u root -p -e "source database/news-management.sql"
   ```

   Nếu tài khoản DB cục bộ có mật khẩu rỗng, bỏ `-p`. Hai lệnh đầu tạo lược đồ, danh mục và dữ liệu khung của các khóa gần đây. Hai lệnh kế tiếp thêm khung từ K2013 đến K2023 và điểm chuẩn. Lệnh cuối tạo bảng tin tức và chuyển năm bài hiện có vào cơ sở dữ liệu. Với bản đã cài, sao lưu rồi nạp các tệp cập nhật cần thiết. Khi chạy lại tệp tin tức, nội dung và trạng thái đã chỉnh sửa được giữ lại.

2. Đóng gói và triển khai.

   ```powershell
   mvn clean package
   $tomcatDir = 'C:\duong-dan\apache-tomcat-10.1.x'
   Copy-Item -LiteralPath 'target\dut-portal.war' -Destination (Join-Path $tomcatDir 'webapps')
   ```

3. Cấu hình JDBC trong cửa sổ PowerShell sẽ chạy Tomcat. Dùng `jdbc:mysql://localhost:3306/dut_portal` cho MySQL hoặc `jdbc:mariadb://localhost:3306/dut_portal` cho MariaDB. Đặt tên tài khoản và mật khẩu theo máy của nhóm.

   ```powershell
   $env:DUT_DB_URL = 'jdbc:mariadb://localhost:3306/dut_portal'
   $env:DUT_DB_USER = 'root'
   $env:DUT_DB_PASSWORD = ''
   & (Join-Path $tomcatDir 'bin\catalina.bat') run
   ```

   Mặc định ứng dụng dùng MySQL tại `localhost:3306`, tài khoản `root` và mật khẩu rỗng. Có thể dùng các thuộc tính JVM `dut.db.url`, `dut.db.user` và `dut.db.password` khi chạy Tomcat theo cấu hình IDE. Mở [cổng DUT trên máy cục bộ](http://localhost:8080/dut-portal/).

   Tài khoản JDBC cần quyền `SELECT` trên `curriculum_programs`, `curriculum_courses` và `admission_scores`. Phần tin tức cần `SELECT`, `INSERT` và `UPDATE` trên `news_articles`. Với tài khoản đã giới hạn quyền theo từng bảng, cấp các quyền tương ứng sau khi tạo bảng.

4. Tạo tài khoản tại **Đăng ký**. Website cấp quyền `USER` cho mọi đăng ký. Để thiết lập Admin đầu tiên, người quản lý cơ sở dữ liệu đăng ký tài khoản bằng email của mình, rồi chạy SQL dưới đây bằng phiên DB có quyền cập nhật. Đăng xuất và đăng nhập lại để nạp quyền vào phiên mới.

   ```sql
   USE dut_portal;
   UPDATE accounts SET account_role = 'ADMIN' WHERE email = 'email-da-dang-ky@example.com';
   SELECT email, account_role FROM accounts WHERE email = 'email-da-dang-ky@example.com';
   ```

## Cấu trúc đồ án

```text
CNWProject/
├── WebContent/
│   ├── WEB-INF/
│   │   ├── views/       JSP và các phần giao diện dùng chung
│   │   └── web.xml      Cấu hình ứng dụng và phiên
│   └── assets/          CSS, JavaScript điều hướng, phông chữ và ảnh trường
├── database/            Lược đồ, danh mục tuyển sinh và khung chương trình
├── src/
│   ├── controller/      Servlet, filter và xử lý HTTP
│   └── model/
│       ├── bean/        Đối tượng dữ liệu
│       ├── bo/          Quy tắc nghiệp vụ và kiểm tra đầu vào
│       └── dao/         Truy vấn JDBC, ánh xạ dữ liệu và kết nối
├── tests/               Kiểm thử HTTP có thể chạy lại
├── docs/                Đặc tả nghiệp vụ và đối chiếu đề bài
└── pom.xml              Cấu hình tạo WAR
```

## Kiểm tra theo yêu cầu

Xem [đặc tả nghiệp vụ, phân quyền và bảng nghiệm thu](docs/DAC-TA.md). Bộ kiểm thử HTTP dùng Python 3 và thư viện chuẩn. Chạy trên cơ sở dữ liệu thử nghiệm đã nạp danh mục và có một tài khoản Admin. Bộ kiểm thử tạo hai tài khoản thử và một ngành tạm, sau đó xóa ngành tạm trong kịch bản kiểm thử.

```powershell
$env:DUT_TEST_ADMIN_EMAIL = 'email-admin-thu@example.com'
$env:DUT_TEST_ADMIN_PASSWORD = 'mat-khau-admin-thu'
python tests/smoke.py http://localhost:8080/dut-portal
python tests/news_management.py http://localhost:8080/dut-portal
```

## Dữ liệu đào tạo

Danh mục dùng mã xét tuyển năm 2026, nên một ngành có thể có nhiều mục cho chuyên ngành hoặc chương trình riêng. Tên khoa theo cơ cấu năm 2026 và được gán theo đơn vị quản lý từng chương trình của DUT. [Công bố của Đại học Đà Nẵng](https://ts.udn.vn/DHCD/Chinhquy/diemchuan/19567) · [Cơ cấu khoa chuyên môn](https://dut.udn.vn/Phong/CTSV/Tintuc/id/12201)

Chi tiết ngành ưu tiên khung đầy đủ mới nhất từ K2023 trở về trước. Bộ chọn khóa hiển thị các khóa có đủ học phần của mọi học kỳ. Mỗi chương trình Cử nhân, Kỹ sư hoặc nhánh chuyên ngành có khung riêng nếu nguồn có ghi. Khi mục tuyển sinh chưa có khung lịch sử tương ứng, trang dùng khóa gần nhất có dữ liệu đầy đủ. [Danh mục khung chương trình DUT](https://sv.dut.udn.vn/G_ListCTDT.aspx) · [Thông báo về chương trình Cử nhân và Kỹ sư](https://cokhi.dut.udn.vn/index.php/thong-bao-khac/thong-bao-dieu-chinh-chuong-trinh-hoc-cu-nhan-ky-su)

Điểm chuẩn 2026 là điểm trúng tuyển đại học chính quy đợt 1 theo mã xét tuyển. Danh sách ngành hiện điểm thi THPT. Chi tiết ngành có thêm điểm Đánh giá tư duy của Đại học Bách khoa Hà Nội quy về thang 30 khi DUT công bố. [Bảng điểm của Đại học Đà Nẵng](https://ts.udn.vn/DHCD/Chinhquy/diemchuan/19567) · [Bảng theo phương thức của DUT](https://dien.dut.udn.vn/tin-tuc/diem-trung-tuyen-dai-hoc-he-chinh-quy-nam-2026/)

Sơ đồ trong Cơ sở vật chất được dựng bằng HTML và CSS. Các điểm trên sơ đồ dẫn tới ảnh và mô tả của từng khu trong đồ án. [Sơ đồ giảng đường của DUT](https://dut.udn.vn/Tintuc/GioiThieu/id/171) · [Thông tin cơ sở vật chất](https://tuyensinh.dut.udn.vn/co-so-vat-chat)

Các trang của đồ án hiển thị dữ liệu đào tạo nội bộ. Nguồn ảnh và giấy phép được ghi tại [trang ghi nguồn ảnh](WebContent/assets/images/credits.html).

Ảnh khuôn viên và hoạt động năm 2026 được lưu trong dự án ở định dạng WebP. [Bộ ảnh Đại học Đà Nẵng](https://www.udn.vn/media/cuoc-thi-ud-media/chi-tiet/anh-dep-cac-truong-dai-hoc-thanh-vien) · [Hội thảo STEM](https://dut.udn.vn/Tintuc/Tintuc/id/12451) · [Triển lãm BKĐN](https://dut.udn.vn/TrangCuuSinhVien/Tintuc/id/11979) · [Tham quan phòng thực hành](https://dut.udn.vn/TrangCanbo/Tintuc/id/11697) · [Ảnh tòa nhà S](https://commons.wikimedia.org/wiki/File:Toa_S_DUT.jpg)

## Tin tức của đồ án

Admin vào **Tài khoản → Quản trị tin tức** để tìm bài, lưu nháp, sửa nội dung, xuất bản hoặc gỡ bài. Có thể chọn ảnh WebP từ thư mục ảnh của đồ án. Mã đường dẫn của bài được đặt khi tạo để liên kết giữ nguyên khi sửa tiêu đề hoặc đăng lại.

Trang chủ lấy ba tin đã đăng mới nhất. Danh sách `/news` mở nội dung bài tại `/news/article?slug=…`. Tin nháp và tin đã gỡ chỉ xuất hiện trong khu quản trị. Năm bài ban đầu được nạp từ [news-management.sql](database/news-management.sql).

Nguồn đối chiếu cho các bài hiện có. [NIRSafe Food](https://dut.udn.vn/Tintuc/Tintuc/id/12464) · [Cố vấn học tập](https://dut.udn.vn/TrangSinhVien/Tintuc/id/12459) · [Kỹ thuật đường sắt](https://dut.udn.vn/Tintuc/Tintuc/id/12455) · [Trải nghiệm STEM](https://dut.udn.vn/Tintuc/Tintuc/id/12451) · [Đồ án đô thị thông minh](https://dut.udn.vn/Tintuc/Tintuc/id/12450)
