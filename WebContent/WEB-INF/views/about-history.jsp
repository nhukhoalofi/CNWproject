<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Lịch sử hình thành" />
<c:set var="activePage" value="about" />
<%@ include file="fragments/header.jspf" %>
<c:url var="anniversaryImage" value="/assets/images/history-30-years.webp" />
<c:url var="archiveImage" value="/assets/images/campus-2007.webp" />
<div class="campus-page campus-about">
    <div class="wrap campus-mast campus-history">
        <div class="campus-intro">
            <h1 id="history-title">Lịch sử hình thành</h1>
            <p>Tiền thân của Trường Đại học Bách khoa là Viện Đại học Đà Nẵng, ra đời năm 1975 để đào tạo nhân lực phục vụ công cuộc tái thiết miền Trung và Tây Nguyên. Từ khóa sinh viên đầu tiên, trường từng bước phát triển thành một trường đại học kỹ thuật thành viên của Đại học Đà Nẵng.</p>
        </div>
        <figure class="campus-figure campus-archive-photo">
            <img src="<c:out value='${anniversaryImage}' />" alt="Ảnh tư liệu lễ kỷ niệm 30 năm thành lập trường" width="425" height="319">
            <figcaption>Dịp kỷ niệm 30 năm, 2005</figcaption>
        </figure>
    </div>
    <div class="wrap">
        <section class="about-section" aria-labelledby="history-milestones-title">
            <h2 id="history-milestones-title">Những mốc phát triển</h2>
            <dl class="campus-timeline about-timeline">
                <div>
                    <dt><time datetime="1975">1975</time></dt>
                    <dd><strong>Thành lập Viện Đại học Đà Nẵng.</strong> Đây là cơ sở tiền thân của trường, với các khoa Điện, Cơ khí, Kinh tế và Cơ bản – Dự bị đại học.</dd>
                </div>
                <div>
                    <dt><time datetime="1976-03-29">03/1976</time></dt>
                    <dd><strong>Khai giảng khóa đầu tiên.</strong> Lễ khai giảng ngày 29/3 đón 329 sinh viên hệ chính quy và 300 học sinh hệ dự bị.</dd>
                </div>
                <div>
                    <dt><time datetime="1976-10">10/1976</time></dt>
                    <dd><strong>Thành lập Trường Đại học Bách khoa Đà Nẵng.</strong> Quyết định 426/TTg của Thủ tướng Chính phủ thành lập trường trên cơ sở Viện Đại học Đà Nẵng.</dd>
                </div>
                <div>
                    <dt><time datetime="1994-04">04/1994</time></dt>
                    <dd><strong>Trở thành trường thành viên của Đại học Đà Nẵng.</strong> Trường mang tên Trường Đại học Kỹ thuật trong giai đoạn này.</dd>
                </div>
                <div>
                    <dt><time datetime="2004-03-09">03/2004</time></dt>
                    <dd><strong>Mang tên Trường Đại học Bách khoa, Đại học Đà Nẵng.</strong> Bộ Giáo dục và Đào tạo ban hành quyết định đổi tên ngày 9/3/2004.</dd>
                </div>
                <div>
                    <dt><time datetime="2025-07-05">07/2025</time></dt>
                    <dd><strong>Kỷ niệm 50 năm hình thành và phát triển.</strong> Nhà trường tổ chức lễ kỷ niệm tại sân khấu ngoài trời khu F, lấy năm 1975 làm mốc khởi đầu.</dd>
                </div>
            </dl>
        </section>
        <section class="about-section campus-tour-feature" aria-labelledby="archive-title">
            <div>
                <h2 id="archive-title">Ảnh tư liệu khuôn viên</h2>
                <p>Những bức ảnh lưu lại các dịp kỷ niệm và diện mạo sân trường qua từng giai đoạn. Ảnh nhà chính năm 2007 ghi lại một góc sân quen thuộc với các thế hệ sinh viên.</p>
                <p class="about-source">Tham khảo chuyên trang Kỷ niệm 50 năm và tư liệu lịch sử của Trường Đại học Bách khoa, Đại học Đà Nẵng.</p>
            </div>
            <figure class="campus-figure about-landscape">
                <img src="<c:out value='${archiveImage}' />" alt="Nhà chính Trường Đại học Bách khoa nhìn qua những tán cây" width="1280" height="960" loading="lazy" decoding="async">
                <figcaption>Nhà chính nhìn từ sân trường năm 2007</figcaption>
            </figure>
        </section>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
