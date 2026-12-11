<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Giới thiệu về trường" />
<c:set var="activePage" value="about" />
<%@ include file="fragments/header.jspf" %>
<c:url var="overviewImage" value="/assets/images/campus.webp" />
<c:url var="smartCampusImage" value="/assets/images/dut-smart-campus.webp" />
<div class="campus-page campus-about">
    <div class="wrap campus-mast campus-split">
        <div class="campus-intro">
            <h1>Giới thiệu về trường</h1>
            <p>Trường Đại học Bách khoa, Đại học Đà Nẵng (DUT) là trường đại học kỹ thuật công lập định hướng nghiên cứu. Trường đào tạo đại học, thạc sĩ và tiến sĩ trong các lĩnh vực kỹ thuật và công nghệ.</p>
            <p>Tại cơ sở 54 Nguyễn Lương Bằng, sinh viên học tập tại giảng đường, thử nghiệm trong phòng thí nghiệm và thực hiện đồ án ở các xưởng thực hành.</p>
            <div class="department-links">
                <a class="campus-link" href="<c:out value='${departmentsUrl}' />#don-vi-ho-tro">Khoa và đơn vị hỗ trợ</a>
                <a class="campus-link" href="<c:out value='${majorsUrl}' />">Các ngành đào tạo</a>
            </div>
        </div>
        <figure class="campus-figure campus-mast-photo">
            <img src="<c:out value='${overviewImage}' />" alt="Sân trường và giảng đường Bách khoa dưới tán phượng đỏ" width="1600" height="1066" fetchpriority="high">
            <figcaption>Khuôn viên Trường Đại học Bách khoa, Đại học Đà Nẵng</figcaption>
        </figure>
    </div>
    <div class="wrap">
        <section class="about-section" aria-labelledby="about-study-title">
            <h2 id="about-study-title">Học tập tại Bách khoa</h2>
            <p>Người học có thể tìm hiểu các hướng đào tạo từ cơ khí, điện và tự động hóa đến công nghệ thông tin, xây dựng, kiến trúc, hóa và môi trường. Mỗi ngành có khung chương trình riêng để sinh viên theo dõi môn học, thực hành và các mốc làm đồ án.</p>
            <div class="about-grid">
                <section aria-labelledby="about-project-title">
                    <h3 id="about-project-title">Học qua dự án</h3>
                    <p>Trong những học phần áp dụng phương pháp học theo dự án (PBL), sinh viên làm việc theo nhóm, chọn phương án kỹ thuật, thử nghiệm và trình bày kết quả. Chẳng hạn, ở học phần Nền và Móng, nhóm phân tích dữ liệu khảo sát địa chất rồi đề xuất phương án móng và thể hiện kết quả bằng bản vẽ.</p>
                </section>
                <section aria-labelledby="about-industry-title">
                    <h3 id="about-industry-title">Thực hành và kết nối nghề nghiệp</h3>
                    <p>Thực tập, xưởng thực hành và đồ án tốt nghiệp giúp sinh viên làm quen với quy trình chuyên môn. Trường cũng phối hợp với doanh nghiệp trong đào tạo, nghiên cứu, thực tập và kết nối tuyển dụng.</p>
                </section>
            </div>
        </section>
        <section class="about-section campus-tour-feature" aria-labelledby="about-research-title">
            <div>
                <h2 id="about-research-title">Nghiên cứu và ứng dụng</h2>
                <p>Các viện, trung tâm và nhóm nghiên cứu của DUT làm việc trong nhiều lĩnh vực như năng lượng, tự động hóa, vật liệu và bảo vệ môi trường.</p>
                <p>Sinh viên có thể tham gia nghiên cứu và giới thiệu sản phẩm tại các ngày hội khoa học. Năm 2026, những đề tài được giới thiệu tại DUT có xe tự hành vận chuyển hàng hóa và môđun tín hiệu mặt đường bằng bê tông xuyên sáng.</p>
                <a class="campus-link" href="<c:out value='${newsUrl}' />">Đọc tin khoa học và hoạt động của trường</a>
            </div>
            <figure class="campus-figure about-landscape">
                <img src="<c:out value='${smartCampusImage}' />" alt="Các tòa nhà thuộc khu Smart Campus nhìn từ sân trường" width="1680" height="1252" loading="lazy" decoding="async">
                <figcaption>Smart Campus nhìn từ sân Trường Đại học Bách khoa</figcaption>
            </figure>
        </section>
        <section class="about-section" aria-labelledby="about-campus-title">
            <h2 id="about-campus-title">Khám phá khuôn viên</h2>
            <p>Từ cổng Nguyễn Lương Bằng, người xem có thể định vị các dãy giảng đường, khu thư viện và phòng thực hành trên sơ đồ. Các điểm trên sơ đồ mở thông tin và hình ảnh tương ứng để tìm hiểu trước khi đến trường.</p>
            <a class="campus-link" href="<c:out value='${facilitiesMapUrl}' />">Xem sơ đồ khuôn viên</a>
            <p class="about-source">Tham khảo Báo cáo thường niên 2025, tài liệu mô tả học phần và chuyên trang Nghiên cứu khoa học của DUT.</p>
        </section>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
