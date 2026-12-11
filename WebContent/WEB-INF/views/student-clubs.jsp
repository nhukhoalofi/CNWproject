<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Câu lạc bộ sinh viên" />
<c:set var="activePage" value="students" />
<%@ include file="fragments/header.jspf" %>
<c:url var="pioneerPhoto" value="/assets/images/student-clubs/pioneer-members.webp" />
<c:url var="pioneerLogo" value="/assets/images/student-clubs/pioneer.webp" />
<c:url var="hugoLogo" value="/assets/images/student-clubs/hugo.webp" />
<c:url var="sclubLogo" value="/assets/images/student-clubs/sclub.webp" />
<c:url var="dancingLogo" value="/assets/images/student-clubs/bk-dancing.webp" />
<c:url var="clubCreditsUrl" value="/assets/images/credits.html" />
<div class="campus-page student-page">
    <div class="wrap student-hero campus-split">
        <div class="campus-intro">
            <h1>Câu lạc bộ sinh viên</h1>
            <p>Từ chế tạo robot, thực hành tiếng Anh đến nhảy hiện đại, các câu lạc bộ ở Bách khoa Đà Nẵng là nơi sinh viên gặp gỡ bạn cùng sở thích và thử sức với những dự án ngoài giờ học.</p>
        </div>
        <figure class="campus-figure">
            <img src="<c:out value='${pioneerPhoto}' />" alt="Các sinh viên nhận giấy khen trên sân khấu tại buổi vinh danh của CLB Pioneer" width="850" height="567" fetchpriority="high">
            <figcaption>Vinh danh sinh viên nghiên cứu khoa học tiêu biểu của CLB Pioneer</figcaption>
        </figure>
    </div>
    <div class="wrap student-content">
        <section aria-labelledby="student-clubs-title">
            <h2 id="student-clubs-title">Một số câu lạc bộ tại DUT</h2>
            <ul class="student-club-grid" role="list">
                <li class="student-club">
                    <div class="student-club-mark">
                        <img src="<c:out value='${pioneerLogo}' />" alt="Logo Pioneer" width="320" height="139" loading="lazy">
                    </div>
                    <div class="student-club-copy">
                        <h3>Pioneer</h3>
                        <p class="student-club-type">Nghiên cứu khoa học và robot</p>
                        <p>Câu lạc bộ thuộc Khoa Điện tử và Trí tuệ nhân tạo, nơi sinh viên làm quen với nghiên cứu và thực hành chế tạo, lập trình robot. Các sân chơi gắn với Pioneer có ETE-Autorace, Sumo Robot và lập trình Edge AI.</p>
                    </div>
                </li>
                <li class="student-club">
                    <div class="student-club-mark">
                        <img src="<c:out value='${hugoLogo}' />" alt="Logo Hugo English Club" width="180" height="180" loading="lazy">
                    </div>
                    <div class="student-club-copy">
                        <h3>Hugo English Club</h3>
                        <p class="student-club-type">Tiếng Anh</p>
                        <p>Nơi sinh viên thực hành tiếng Anh qua giao lưu và hoạt động nhóm. Các thành viên từng đại diện DUT thi tiếng Anh dành cho sinh viên và giành giải Nhì vòng chung kết khu vực miền Trung.</p>
                    </div>
                </li>
                <li class="student-club">
                    <div class="student-club-mark">
                        <img src="<c:out value='${sclubLogo}' />" alt="Logo SClub" width="200" height="200" loading="lazy">
                    </div>
                    <div class="student-club-copy">
                        <h3>SClub</h3>
                        <p class="student-club-type">Kỹ năng mềm</p>
                        <p>Câu lạc bộ trực thuộc Hội Sinh viên DUT. Các buổi sinh hoạt, hội trại và hoạt động tình nguyện cho thành viên cơ hội luyện giao tiếp, phối hợp với đồng đội và tổ chức chương trình.</p>
                    </div>
                </li>
                <li class="student-club">
                    <div class="student-club-mark" aria-hidden="true">
                        <span class="student-club-monogram">BKM</span>
                        <small>Ký hiệu</small>
                    </div>
                    <div class="student-club-copy">
                        <h3>BK Media</h3>
                        <p class="student-club-type">Truyền thông</p>
                        <p>Nhóm sinh viên ghi lại hoạt động của trường qua ảnh và sản phẩm truyền thông. Năm 2026, câu lạc bộ tổ chức chương trình tình nguyện xuân “Trạm Nắng Về” tại xã Hùng Sơn, Đà Nẵng.</p>
                    </div>
                </li>
                <li class="student-club">
                    <div class="student-club-mark">
                        <img src="<c:out value='${dancingLogo}' />" alt="Logo BK Dancing" width="200" height="200" loading="lazy">
                    </div>
                    <div class="student-club-copy">
                        <h3>BK Dancing</h3>
                        <p class="student-club-type">Nhảy hiện đại</p>
                        <p>Nhóm nhảy của sinh viên Bách khoa từng biểu diễn trong các chương trình giao lưu văn hóa của trường và đạt giải Phong cách tại BK’s Got Talent với tiết mục nhảy hiện đại.</p>
                    </div>
                </li>
                <li class="student-club">
                    <div class="student-club-mark" aria-hidden="true">
                        <span class="student-club-monogram">DES</span>
                        <small>Ký hiệu</small>
                    </div>
                    <div class="student-club-copy">
                        <h3>DUT Esport</h3>
                        <p class="student-club-type">Thể thao điện tử</p>
                        <p>Câu lạc bộ do Hội Sinh viên trường ra mắt. Các thành viên giao lưu, luyện phối hợp theo đội và tham gia những giải đấu nội bộ hoặc giải sinh viên tại Đà Nẵng.</p>
                    </div>
                </li>
            </ul>
            <p class="student-source">Các ký hiệu chữ là minh họa của đồ án. <a href="<c:out value='${clubCreditsUrl}' />">Nguồn biểu trưng và hình ảnh</a></p>
        </section>
        <section class="campus-section" aria-labelledby="student-join-title">
            <h2 id="student-join-title">Tìm câu lạc bộ phù hợp</h2>
            <p>Tuần chào đón tân sinh viên là dịp để tìm hiểu các nhóm, gặp thành viên và hỏi về buổi sinh hoạt. Bạn cũng có thể liên hệ Đoàn–Hội hoặc Liên chi đoàn của khoa để hỏi về lịch giới thiệu và đợt tuyển thành viên.</p>
            <a class="campus-link" href="<c:out value='${studentUnionUrl}' />">Tìm hiểu Đoàn Thanh niên và Hội Sinh viên</a>
        </section>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
