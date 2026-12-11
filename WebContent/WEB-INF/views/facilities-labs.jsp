<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Phòng thí nghiệm" />
<c:set var="activePage" value="facilities" />
<%@ include file="fragments/header.jspf" %>
<c:url var="labImage" value="/assets/images/dut-phong-robot-2026.webp" />
<div class="campus-page campus-facilities">
    <div class="wrap campus-intro campus-facility-mast">
        <h1><c:out value="${pageTitle}" /></h1>
        <p>Tìm các xưởng và phòng thực hành theo từng khu của trường.</p>
    </div>
    <div class="wrap campus-tour">
        <section id="phong-thi-nghiem" class="campus-tour-feature campus-tour-reversed" aria-labelledby="laboratory-title" tabindex="-1">
            <div class="campus-tour-intro">
                <h2 id="laboratory-title">Các khu thực hành</h2>
                <p>Các phòng thí nghiệm, xưởng và trung tâm thực hành hỗ trợ học phần chuyên ngành, đồ án và nghiên cứu.</p>
                <dl class="campus-lab-list">
                    <div><dt>Khu D</dt><dd>Thí nghiệm và thực hành hóa học</dd></div>
                    <div><dt>Khu G</dt><dd>Nghiên cứu bảo vệ môi trường</dd></div>
                    <div><dt>Khu I</dt><dd>Thí nghiệm điện</dd></div>
                    <div><dt>Khu K</dt><dd>Xưởng cơ khí và thực hành</dd></div>
                    <div><dt>Khu M</dt><dd>Thực hành cơ khí, tự động hóa và thí nghiệm động cơ ô tô</dd></div>
                </dl>
            </div>
            <figure class="campus-figure">
                <img src="<c:out value='${labImage}' />" alt="Người tham quan quan sát cánh tay robot ABB tại khu thực hành của DUT" width="850" height="478" loading="lazy" decoding="async">
                <figcaption>Trải nghiệm cánh tay robot tại khu thực hành Khoa Cơ khí, tháng 1 năm 2026</figcaption>
            </figure>
        </section>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
