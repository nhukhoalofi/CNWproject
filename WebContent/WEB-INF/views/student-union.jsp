<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Đoàn Thanh niên – Hội Sinh viên" />
<c:set var="activePage" value="students" />
<%@ include file="fragments/header.jspf" %>
<c:url var="springVolunteerPhoto" value="/assets/images/student-life/xuan-tinh-nguyen-2026.webp" />
<c:url var="unionCongressPhoto" value="/assets/images/student-life/dai-hoi-hoi-sinh-vien-2026.webp" />
<div class="campus-page student-page">
    <div class="wrap student-hero campus-split">
        <div class="campus-intro">
            <h1><c:out value="${pageTitle}" /></h1>
            <p>Đoàn Thanh niên và Hội Sinh viên Trường Đại học Bách khoa, Đại học Đà Nẵng kết nối sinh viên qua các chương trình tình nguyện, hoạt động học thuật, văn nghệ và thể thao.</p>
        </div>
        <figure class="campus-figure">
            <img src="<c:out value='${springVolunteerPhoto}' />" alt="Sinh viên áo xanh nhận mũ tình nguyện tại lễ ra quân" width="850" height="567" fetchpriority="high">
            <figcaption>Lễ ra quân Xuân tình nguyện, tháng 1 năm 2026</figcaption>
        </figure>
    </div>
    <div class="wrap student-content">
        <div class="student-feature">
            <section class="student-feature-copy" aria-labelledby="youth-union-title">
                <h2 id="youth-union-title">Đoàn Thanh niên</h2>
                <p>Đoàn trường phối hợp với các Liên chi đoàn tại khoa để tổ chức hoạt động cho đoàn viên. Các chiến dịch Xuân tình nguyện và Mùa hè xanh tập hợp sinh viên từ nhiều khoa, câu lạc bộ và đội nhóm.</p>
                <p>Trong đợt Xuân tình nguyện 2026, 23 đơn vị hưởng ứng chương trình. Các đội tham gia công trình thanh niên, cải thiện cảnh quan và hỗ trợ người dân ở những địa bàn khó khăn.</p>
                <a class="campus-link" href="<c:out value='${studentActivitiesUrl}' />#tinh-nguyen">Xem hoạt động tình nguyện</a>
            </section>
            <section class="student-feature-copy" aria-labelledby="student-union-title">
                <h2 id="student-union-title">Hội Sinh viên</h2>
                <p>Hội Sinh viên tập hợp hội viên và tạo không gian để sinh viên gặp gỡ, học hỏi qua các câu lạc bộ, đội và nhóm. Các hoạt động gồm hỗ trợ học tập, rèn luyện kỹ năng, văn nghệ, thể thao và phục vụ cộng đồng.</p>
                <p>Cuối nhiệm kỳ 2023–2026, Hội Sinh viên Trường báo cáo có 26 câu lạc bộ, đội và nhóm trực thuộc, với hơn 1.500 thành viên thường trực.</p>
                <a class="campus-link" href="<c:out value='${studentClubsUrl}' />">Khám phá các câu lạc bộ</a>
            </section>
        </div>
        <section class="student-feature" aria-labelledby="five-good-title">
            <figure class="campus-figure">
                <img src="<c:out value='${unionCongressPhoto}' />" alt="Ban Chấp hành Hội Sinh viên khóa XI ra mắt tại Đại hội" width="850" height="524" loading="lazy" decoding="async">
                <figcaption>Đại hội Hội Sinh viên khóa XI, nhiệm kỳ 2026–2028</figcaption>
            </figure>
            <div class="student-feature-copy">
                <h2 id="five-good-title">Phong trào Sinh viên 5 tốt</h2>
                <p>Hội Sinh viên tiếp tục lấy phong trào Sinh viên 5 tốt làm trọng tâm trong nhiệm kỳ 2026–2028. Sinh viên rèn luyện theo năm tiêu chí gồm đạo đức, học tập, thể lực, tình nguyện và hội nhập.</p>
                <p>Chương trình công tác Hội đề ra các hoạt động hỗ trợ nghiên cứu, phát triển ngoại ngữ và kết nối với giảng viên, doanh nghiệp, cựu sinh viên.</p>
            </div>
        </section>
        <p class="student-source">Tư liệu từ lễ ra quân Xuân tình nguyện và Đại hội đại biểu Hội Sinh viên Trường Đại học Bách khoa năm 2026.</p>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
