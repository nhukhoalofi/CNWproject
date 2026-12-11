<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="pageTitle" value="Ngành đào tạo" />
<c:set var="activePage" value="majors" />
<%@ include file="fragments/header.jspf" %>
<div class="page-intro">
    <div class="wrap">
        <h1>Ngành đào tạo</h1>
        <p>Tìm theo tên, mã ngành hoặc chọn khoa phụ trách.</p>
    </div>
</div>
<section class="wrap section catalog-section" aria-labelledby="major-list-title">
    <c:set var="searchUrl" value="${majorsUrl}" />
    <%@ include file="fragments/search.jspf" %>
    <div class="section-heading">
        <h2 id="major-list-title">Danh sách ngành</h2>
        <span class="result-count"><c:out value="${fn:length(majors)}" /> ngành</span>
    </div>
    <c:choose>
        <c:when test="${empty majors}">
            <div class="empty-state"><p>Không tìm thấy ngành phù hợp. Hãy thử từ khóa hoặc khoa khác.</p></div>
        </c:when>
        <c:otherwise><%@ include file="fragments/major-list.jspf" %></c:otherwise>
    </c:choose>
    <p class="catalog-note">Danh mục năm 2026 gồm ngành, chuyên ngành và chương trình đào tạo. Mỗi mục hiển thị mã xét tuyển tương ứng.</p>
</section>
<%@ include file="fragments/footer.jspf" %>
