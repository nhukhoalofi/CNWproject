USE dut_portal;

CREATE TABLE IF NOT EXISTS news_articles (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    slug         VARCHAR(100) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    title        VARCHAR(200) NOT NULL,
    category     VARCHAR(80) NOT NULL,
    summary      VARCHAR(500) NOT NULL,
    image        VARCHAR(255) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
    image_alt    VARCHAR(200) NOT NULL,
    source_title VARCHAR(200) NOT NULL,
    body         TEXT NOT NULL,
    published_on DATE,
    is_published BOOLEAN NOT NULL DEFAULT FALSE,
    version      INT NOT NULL DEFAULT 1,
    CONSTRAINT uq_news_article_slug UNIQUE (slug),
    CONSTRAINT chk_news_publication CHECK (is_published IN (0, 1) AND (is_published = 0 OR published_on IS NOT NULL)),
    CONSTRAINT chk_news_article_version CHECK (version > 0),
    INDEX ix_news_article_public (is_published, published_on, id)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;

-- Import the existing articles once. Publication state and edits are kept when the migration is rerun.
INSERT INTO news_articles (slug, title, category, summary, image, image_alt, source_title, body, published_on, is_published)
VALUES
    ('do-an-do-thi-thong-minh', 'Khoa Xây dựng đưa bài toán đô thị vào định hướng đồ án tốt nghiệp', 'Đào tạo', 'Giảng viên, chuyên gia và doanh nghiệp trao đổi về các đề tài xây dựng đô thị thông minh có thể áp dụng tại Đà Nẵng.', '/assets/images/dut-news-do-thi.webp', 'Diễn giả trao đổi về dữ liệu hạ tầng dựa trên bản sao số tại hội thảo Khoa Xây dựng', 'Phòng Công tác sinh viên, Trường Đại học Bách khoa, Đại học Đà Nẵng', 'Tại hội thảo sáng 5/12/2026, Khoa Xây dựng giới thiệu chuẩn đầu ra đồ án của chuyên ngành Kỹ thuật và quản lý xây dựng đô thị thông minh. Đại diện các đơn vị của thành phố chia sẻ những vấn đề về dữ liệu không gian và hạ tầng mà sinh viên có thể tiếp cận khi làm đề tài.

Các bên thảo luận việc dùng mô hình thông tin công trình, hệ thống thông tin địa lý và bản sao số trong thiết kế và quản lý công trình. Một đề xuất tại hội thảo là mời kỹ sư doanh nghiệp cùng hướng dẫn đồ án để sinh viên làm quen với dữ liệu và yêu cầu nghề nghiệp thực tế.', '2026-12-07', TRUE),
    ('trai-nghiem-stem-tai-dut', 'Học sinh, sinh viên trải nghiệm in 3D và robot tại DUT', 'Sự kiện', 'Hội thảo STEM ngày 5/12 kết hợp các chuyên đề công nghệ chế tạo với chuyến tham quan thực hành tại Khoa Cơ khí.', '/assets/images/dut-trai-nghiem-stem-2026.webp', 'Người tham dự quan sát mẫu thiết bị bay trong khu trải nghiệm STEM tại DUT', 'Phòng Công tác sinh viên, Trường Đại học Bách khoa, Đại học Đà Nẵng', 'DUT và Liên hiệp các Hội Khoa học và Kỹ thuật thành phố Đà Nẵng tổ chức chương trình chiều 5/12/2026. Các chuyên đề trao đổi về kỹ thuật chế tạo, ứng dụng in 3D khi phát triển sản phẩm và vai trò của robot trong công nghiệp.

Sau phần trao đổi, người tham dự ghé Trung tâm KUKA và các phòng thí nghiệm của Khoa Cơ khí. Hoạt động tham quan giúp học sinh và sinh viên quan sát thiết bị thực tế, tìm hiểu cách robot vận hành và cách công nghệ tự động hóa được đưa vào sản xuất.', '2026-12-07', TRUE),
    ('ky-thuat-duong-sat-toc-do-cao', 'DUT giới thiệu chuyên ngành phương tiện đường sắt tốc độ cao', 'Đào tạo', 'Chuyên ngành thuộc ngành Kỹ thuật Cơ khí, tập trung vào thiết kế, vận hành và bảo trì phương tiện đường sắt hiện đại.', '/assets/images/dut-news-duong-sat.webp', 'Ảnh buổi ký kết hợp tác về đường sắt được dùng trong bài giới thiệu chuyên ngành', 'Trường Đại học Bách khoa, Đại học Đà Nẵng', 'Nội dung đào tạo bắt đầu từ cơ học, sức bền vật liệu, cơ khí động lực, kỹ thuật điện và điều khiển tự động. Trên nền tảng đó, sinh viên tìm hiểu cấu tạo đầu máy và toa xe, hệ truyền động, động lực học phương tiện và cách chẩn đoán hư hỏng.

Chương trình cũng giới thiệu các hệ thống cơ điện và công nghệ dùng trong giao thông đường sắt đô thị. Những kiến thức này hướng tới công việc kỹ thuật trong các dự án đường sắt tốc độ cao và mạng lưới giao thông đô thị.', '2026-12-10', TRUE),
    ('tong-ket-ho-tro-sinh-vien', 'DUT tổng kết hoạt động hỗ trợ và cố vấn học tập', 'Sinh viên', 'Hội nghị ngày 10/12 nhìn lại công tác sinh viên năm học 2025–2026 và bàn cách hỗ trợ sớm người học có nguy cơ chậm tiến độ.', '/assets/images/dut-news-co-van.webp', 'Toàn cảnh hội trường trong buổi tổng kết công tác sinh viên và cố vấn học tập', 'Phòng Công tác sinh viên, Trường Đại học Bách khoa, Đại học Đà Nẵng', 'Đại diện các khoa, phòng chức năng, Đoàn Thanh niên, Hội Sinh viên và đội ngũ cố vấn học tập cùng rà soát kết quả hỗ trợ người học. Hội nghị xem xét việc tư vấn học tập, hướng nghiệp và phối hợp giữa các đơn vị trong năm học vừa qua.

Trong năm học 2026–2027, trường dự kiến triển khai lại đề án cố vấn học tập và xây dựng cơ chế cảnh báo sớm. Các đơn vị cũng thảo luận cách giúp sinh viên đáp ứng chuẩn đầu ra, tiếp cận cơ hội thực tập và hoàn thành chương trình đúng tiến độ.', '2026-12-11', TRUE),
    ('thiet-bi-ai-sang-loc-thuc-pham', 'Nhóm DUT phát triển thiết bị AI sàng lọc dư lượng thuốc bảo vệ thực vật', 'Nghiên cứu', 'Thiết bị cầm tay NIRSafe Food của nhóm nghiên cứu DUT kết hợp quang phổ và AI để hỗ trợ kiểm tra sơ bộ rau, củ, quả.', '/assets/images/dut-news-nirsafe.webp', 'Nhóm nghiên cứu NIRSafe Food chụp ảnh tại buổi họp về đề tài', 'Trường Đại học Bách khoa, Đại học Đà Nẵng', 'Đề tài khoa học và công nghệ cấp thành phố do DUT chủ trì được nghiệm thu ngày 7/12/2026. Nhóm do PGS.TS. Nguyễn Thị Thanh Xuân phụ trách, phát triển thiết bị NIRSafe Food cùng cơ sở dữ liệu phổ, mô hình học sâu và ứng dụng trên web và điện thoại.

Thiết bị thu dữ liệu phổ mà vẫn giữ nguyên mẫu rau, củ, quả. Nhóm khảo sát 19 hoạt chất và dùng kết quả đo để chọn những mẫu cần phân tích thêm. Kết luận chính thức dựa trên kiểm nghiệm theo phương pháp tiêu chuẩn.', '2026-12-11', TRUE)
ON DUPLICATE KEY UPDATE id = news_articles.id;
