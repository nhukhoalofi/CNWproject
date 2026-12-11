<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Thư viện và học liệu" />
<c:set var="activePage" value="facilities" />
<%@ include file="fragments/header.jspf" %>
<c:url var="libraryImage" value="/assets/images/dut-trung-tam-hoc-lieu.webp" />
<div class="campus-page campus-facilities">
    <div class="wrap campus-intro campus-facility-mast">
        <h1><c:out value="${pageTitle}" /></h1>
        <p>Không gian đọc và tìm tài liệu học tập trong khuôn viên DUT.</p>
    </div>
    <div class="wrap campus-tour">
        <section id="thu-vien" class="campus-tour-feature" aria-labelledby="library-title" tabindex="-1">
            <figure class="campus-figure">
                <img src="<c:out value='${libraryImage}' />" alt="Mặt trước và biển tên Trung tâm Học liệu và Truyền thông" width="1360" height="827" loading="lazy" decoding="async">
                <figcaption>Trung tâm Học liệu và Truyền thông</figcaption>
            </figure>
            <div class="campus-tour-intro">
                <h2 id="library-title">Khu R</h2>
                <p>Sinh viên có thể sử dụng không gian đọc và tra cứu tài liệu học tập tại khu R. Dịch vụ thư viện do Trung tâm Công nghệ thông tin và Học liệu số phụ trách.</p>
            </div>
        </section>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
