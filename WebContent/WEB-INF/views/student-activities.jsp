<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Hoạt động sinh viên" />
<c:set var="activePage" value="students" />
<%@ include file="fragments/header.jspf" %>
<c:url var="techshowPhoto" value="/assets/images/dut-trien-lam-sinh-vien-2026.webp" />
<c:url var="summerVolunteerPhoto" value="/assets/images/student-life/mua-he-xanh-tra-linh-2026.webp" />
<c:url var="stemPhoto" value="/assets/images/dut-trai-nghiem-stem-2026.webp" />
<c:url var="footballPhoto" value="/assets/images/student-life/bong-da-sv7-2026.webp" />
<c:url var="welcomePhoto" value="/assets/images/student-life/bk-start-2026.webp" />
<c:url var="stemArticle" value="/news/article">
    <c:param name="slug" value="trai-nghiem-stem-tai-dut" />
</c:url>
<div class="campus-page student-page">
    <div class="wrap student-hero campus-split">
        <div class="campus-intro">
            <h1><c:out value="${pageTitle}" /></h1>
            <p>Sinh viên Bách khoa làm đề tài, mang kiến thức kỹ thuật vào các công trình cộng đồng và cùng nhau tổ chức hoạt động thể thao, văn nghệ.</p>
        </div>
        <figure class="campus-figure">
            <img src="<c:out value='${techshowPhoto}' />" alt="Sinh viên giới thiệu mô hình kỹ thuật tại gian trưng bày của Khoa Cơ khí" width="850" height="588" fetchpriority="high">
            <figcaption>Gian trưng bày Khoa Cơ khí tại ngày hội BKĐN 2026</figcaption>
        </figure>
    </div>
    <div class="wrap student-content">
        <section class="student-feature" id="tinh-nguyen" aria-labelledby="summer-volunteer-title" tabindex="-1">
            <figure class="campus-figure">
                <img src="<c:out value='${summerVolunteerPhoto}' />" alt="Ảnh ghép các lớp học và công trình của sinh viên tình nguyện tại xã Trà Linh" width="850" height="478" loading="lazy" decoding="async">
                <figcaption>Chiến dịch Mùa hè xanh 2026 tại xã Trà Linh, Đà Nẵng</figcaption>
            </figure>
            <div class="student-feature-copy">
                <h2 id="summer-volunteer-title">Mùa hè xanh tại Trà Linh</h2>
                <p>Từ ngày 20 tháng 7 đến ngày 2 tháng 8 năm 2026, hơn 100 sinh viên DUT tham gia chiến dịch tại xã Trà Linh. Các đội tình nguyện góp sức lắp 50 trụ đèn năng lượng mặt trời, tổ chức hoạt động STEM cho trẻ em và hướng dẫn người dân sử dụng dịch vụ số.</p>
                <p>Sinh viên còn xây dựng một trang web giới thiệu du lịch địa phương để hỗ trợ xã quảng bá các điểm đến.</p>
            </div>
        </section>
        <div class="student-article-grid">
            <article class="student-article">
                <figure class="campus-figure">
                    <img src="<c:out value='${stemPhoto}' />" alt="Người tham dự quan sát mô hình thiết bị bay tại buổi trải nghiệm STEM" width="850" height="567" loading="lazy" decoding="async">
                    <figcaption>Trải nghiệm STEM tại DUT, tháng 12 năm 2026</figcaption>
                </figure>
                <h2>Nghiên cứu và sáng tạo</h2>
                <p>Tại ngày hội BKĐN, sinh viên giới thiệu đồ án và sản phẩm nghiên cứu như robot giáo dục, ứng dụng trí tuệ nhân tạo và hệ thống tự động. Khoa Cơ khí cũng giới thiệu công nghệ in 3D và thiết bị tự hành trong chương trình trải nghiệm STEM tháng 12 năm 2026.</p>
                <a class="campus-link" href="<c:out value='${stemArticle}' />">Đọc bài về trải nghiệm STEM</a>
            </article>
            <article class="student-article">
                <figure class="campus-figure">
                    <img src="<c:out value='${footballPhoto}' />" alt="Đội bóng sinh viên DUT áo vàng triển khai bóng trên sân" width="850" height="566" loading="lazy" decoding="async">
                    <figcaption>Đội bóng sinh viên DUT tại giải SV7 năm 2026</figcaption>
                </figure>
                <h2>Thể thao sinh viên</h2>
                <p>Ở Đại hội Thể thao Sinh viên Đại học Đà Nẵng lần thứ XIV năm 2026, đoàn DUT đạt giải Nhì toàn đoàn. Đội bóng đá nam và đội bóng chuyền nam giành giải Nhất ở các nội dung tương ứng.</p>
            </article>
            <article class="student-article">
                <figure class="campus-figure">
                    <img src="<c:out value='${welcomePhoto}' />" alt="Tiết mục biểu diễn trên sân khấu chương trình chào tân sinh viên DUT" width="850" height="577" loading="lazy" decoding="async">
                    <figcaption>Đêm nhạc hội BK START 2026</figcaption>
                </figure>
                <h2>Ngày hội chào tân sinh viên</h2>
                <p>BK START chào đón sinh viên năm nhất bằng các gian hàng, trò chơi tập thể và buổi giao lưu theo khoa. Năm 2026, chương trình kết thúc bằng đêm nhạc có các tiết mục do sinh viên và khách mời biểu diễn.</p>
            </article>
        </div>
        <p class="student-source">Tư liệu từ các bài viết của Trường Đại học Bách khoa về hoạt động sinh viên năm 2026.</p>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
