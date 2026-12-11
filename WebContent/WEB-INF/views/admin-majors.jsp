<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="pageTitle" value="Quản trị ngành đào tạo" />
<c:set var="activePage" value="admin" />
<%@ include file="fragments/header.jspf" %>
<c:url var="createUrl" value="/admin/majors/new" />
<c:url var="deleteUrl" value="/admin/majors/delete" />
<div class="page-intro">
    <div class="wrap detail-intro">
        <div>
            <h1>Quản trị ngành đào tạo</h1>
            <p>Tìm kiếm và cập nhật danh mục ngành hiển thị trên website.</p>
        </div>
        <a class="button button-primary" href="<c:out value='${createUrl}' />"><span aria-hidden="true">+</span> Thêm ngành</a>
    </div>
</div>
<section class="wrap section" aria-labelledby="admin-list-title">
    <c:if test="${not empty error}"><p class="message message-error" role="alert"><c:out value="${error}" /></p></c:if>
    <c:set var="searchUrl" value="${adminMajorsUrl}" />
    <%@ include file="fragments/search.jspf" %>
    <div class="section-heading">
        <h2 id="admin-list-title">Danh sách quản lý</h2>
        <span class="result-count"><c:out value="${fn:length(majors)}" /> ngành</span>
    </div>
    <c:choose>
        <c:when test="${empty majors}">
            <div class="empty-state"><p>Không tìm thấy ngành phù hợp.</p></div>
        </c:when>
        <c:otherwise>
            <div class="table-shell" role="region" aria-labelledby="admin-list-title" tabindex="0">
                <table class="admin-table">
                    <thead>
                        <tr><th scope="col">Mã ngành</th><th scope="col">Tên ngành</th><th scope="col">Khoa đào tạo</th><th scope="col">Nổi bật</th><th scope="col">Thao tác</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${majors}">
                            <c:url var="detailUrl" value="/major"><c:param name="id" value="${item.id}" /></c:url>
                            <c:url var="editUrl" value="/admin/majors/edit"><c:param name="id" value="${item.id}" /></c:url>
                            <tr>
                                <td><span class="code-label"><c:out value="${item.code}" /></span></td>
                                <th scope="row"><a href="<c:out value='${detailUrl}' />"><c:out value="${item.name}" /></a></th>
                                <td><c:out value="${item.department.name}" /></td>
                                <td><c:choose><c:when test="${item.featured}">Có</c:when><c:otherwise>Không</c:otherwise></c:choose></td>
                                <td>
                                    <div class="row-actions">
                                        <a class="button button-outline button-small" href="<c:out value='${editUrl}' />" aria-label="Sửa ngành <c:out value='${item.name}' />">Sửa</a>
                                        <details class="delete-details">
                                            <summary class="button button-danger-outline button-small" aria-label="Xóa ngành <c:out value='${item.name}' />">Xóa</summary>
                                            <form action="<c:out value='${deleteUrl}' />" method="post">
                                                <p>Xóa ngành <strong><c:out value="${item.name}" /></strong> khỏi danh mục và các danh sách quan tâm?</p>
                                                <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}' />">
                                                <input type="hidden" name="id" value="<c:out value='${item.id}' />">
                                                <button class="button button-danger button-small" type="submit">Xác nhận xóa</button>
                                            </form>
                                        </details>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</section>
<%@ include file="fragments/footer.jspf" %>
