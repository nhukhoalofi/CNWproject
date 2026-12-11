<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Khoa đào tạo" />
<c:set var="activePage" value="departments" />
<%@ include file="fragments/header.jspf" %>
<c:url var="facultyImage" value="/assets/images/campus.webp" />
<div class="campus-page campus-departments">
    <div class="wrap campus-mast campus-split">
        <div class="campus-intro">
            <h1>Khoa đào tạo</h1>
            <p>Tìm hiểu các khoa chuyên môn và xem những ngành đang được giới thiệu theo từng khoa.</p>
            <a class="campus-link" href="#department-list-title">Danh sách khoa</a>
        </div>
        <figure class="campus-figure campus-mast-photo">
            <img src="<c:out value='${facultyImage}' />" alt="Hàng phượng trong khuôn viên Trường Đại học Bách khoa" width="1600" height="1066" fetchpriority="high">
            <figcaption>Khuôn viên Trường Đại học Bách khoa</figcaption>
        </figure>
    </div>
    <section class="wrap campus-section" aria-labelledby="department-list-title">
        <h2 id="department-list-title">Danh sách khoa</h2>
        <c:choose>
            <c:when test="${empty departments}">
                <p>Chưa có khoa đào tạo trong danh mục.</p>
            </c:when>
            <c:otherwise>
                <ul class="campus-directory" role="list">
                    <c:forEach var="department" items="${departments}">
                        <c:url var="departmentMajorsUrl" value="/majors">
                            <c:param name="department" value="${department.id}" />
                        </c:url>
                        <li class="campus-directory-item">
                            <h3><c:out value="${department.name}" /></h3>
                            <div>
                                <p><c:out value="${department.description}" /></p>
                                <div class="department-links">
                                    <a class="campus-link" href="<c:out value='${departmentMajorsUrl}' />" aria-label="Xem ngành thuộc <c:out value='${department.name}' />">Xem ngành của khoa</a>
                                    <c:if test="${not empty departmentWebsites[department.id]}">
                                        <a class="campus-link" href="<c:out value='${departmentWebsites[department.id]}' />" aria-label="Website chính thức của <c:out value='${department.name}' />">Website của khoa</a>
                                    </c:if>
                                </div>
                            </div>
                        </li>
                    </c:forEach>
                </ul>
            </c:otherwise>
        </c:choose>
        <p class="campus-note">Các khoa chuyên môn theo cơ cấu tổ chức của Trường Đại học Bách khoa, Đại học Đà Nẵng năm 2026.</p>
    </section>
    <section class="wrap campus-section" id="don-vi-ho-tro" aria-labelledby="department-services-title">
        <h2 id="department-services-title">Các đơn vị hỗ trợ</h2>
        <ul class="campus-directory" role="list">
            <li class="campus-directory-item">
                <h3>Phòng Đào tạo và Bảo đảm chất lượng</h3>
                <div><p>Đầu mối thông tin về đào tạo và quản lý chương trình.</p>
                    <a class="campus-link" href="https://dut.udn.vn/Phong/Daotao">Website Phòng Đào tạo và Bảo đảm chất lượng</a></div>
            </li>
            <li class="campus-directory-item">
                <h3>Phòng Công tác sinh viên</h3>
                <div><p>Đầu mối thông tin về hoạt động, chính sách và hỗ trợ sinh viên.</p>
                    <a class="campus-link" href="https://dut.udn.vn/Phong/CTSV">Website Phòng Công tác sinh viên</a></div>
            </li>
            <li class="campus-directory-item">
                <h3>Trung tâm Công nghệ thông tin và Học liệu số</h3>
                <div><p>Đơn vị hỗ trợ công nghệ thông tin và khai thác tài nguyên học liệu.</p>
                    <a class="campus-link" href="https://dut.udn.vn/TTHLTT">Website Trung tâm Công nghệ thông tin và Học liệu số</a></div>
            </li>
        </ul>
    </section>
</div>
<%@ include file="fragments/footer.jspf" %>
