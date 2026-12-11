<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="pageTitle" value="Ngành học quan tâm" />
<c:set var="activePage" value="favorites" />
<%@ include file="fragments/header.jspf" %>
<div class="page-intro">
    <div class="wrap">
        <h1>Ngành học quan tâm</h1>
        <p>Danh sách ngành đã lưu của <c:out value="${currentUser.fullName}" />.</p>
    </div>
</div>
<section class="wrap section catalog-section" aria-labelledby="favorites-title">
    <div class="section-heading">
        <h2 id="favorites-title">Ngành đã lưu</h2>
        <span class="result-count"><c:out value="${fn:length(majors)}" /> ngành</span>
    </div>
    <c:choose>
        <c:when test="${empty majors}">
            <div class="empty-state">
                <p>Bạn chưa lưu ngành nào. Mở trang chi tiết của một ngành để lưu vào đây.</p>
                <a class="button button-primary" href="<c:out value='${majorsUrl}' />">Khám phá ngành đào tạo</a>
            </div>
        </c:when>
        <c:otherwise><%@ include file="fragments/major-list.jspf" %></c:otherwise>
    </c:choose>
</section>
<%@ include file="fragments/footer.jspf" %>
