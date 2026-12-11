<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Yêu cầu chưa hoàn tất" />
<%@ include file="fragments/header.jspf" %>
<c:set var="errorStatus" value="${empty status ? requestScope['jakarta.servlet.error.status_code'] : status}" />
<div class="wrap section auth-layout">
    <section class="content-panel" aria-labelledby="error-title">
        <c:if test="${not empty errorStatus}"><p class="card-meta">Mã trạng thái <c:out value="${errorStatus}" /></p></c:if>
        <h1 id="error-title">
            <c:choose>
                <c:when test="${errorStatus eq 403}">Truy cập bị từ chối</c:when>
                <c:when test="${errorStatus eq 404}">Không tìm thấy trang</c:when>
                <c:otherwise>Yêu cầu chưa hoàn tất</c:otherwise>
            </c:choose>
        </h1>
        <p><c:out value="${empty error ? 'Bạn có thể quay về trang chủ hoặc mở danh sách ngành để tiếp tục.' : error}" /></p>
        <div class="actions">
            <a class="button button-primary" href="<c:out value='${homeUrl}' />">Về trang chủ</a>
            <a class="button button-outline" href="<c:out value='${majorsUrl}' />">Danh sách ngành</a>
        </div>
    </section>
</div>
<%@ include file="fragments/footer.jspf" %>
