<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="pageTitle" value="Quản trị tin tức" />
<c:set var="activePage" value="adminNews" />
<%@ include file="fragments/header.jspf" %>
<c:url var="newsAdminUrl" value="/admin/news" />
<c:url var="newArticleUrl" value="/admin/news/new" />
<div class="page-intro">
    <div class="wrap detail-intro">
        <div>
            <h1>Quản trị tin tức</h1>
            <p>Soạn bản nháp, cập nhật nội dung và chọn bài hiển thị trên website.</p>
        </div>
        <a class="button button-primary" href="<c:out value='${newArticleUrl}' />">Viết bài mới</a>
    </div>
</div>
<section class="wrap section" aria-labelledby="news-admin-list">
    <form class="search-form" method="get" action="<c:out value='${newsAdminUrl}' />" role="search" aria-label="Tìm bài viết">
        <div class="field">
            <label for="news-query">Từ khóa</label>
            <input id="news-query" name="q" type="search" maxlength="100" value="<c:out value='${q}' />"
                   placeholder="Tiêu đề hoặc mã đường dẫn">
        </div>
        <div class="field">
            <label for="news-status">Trạng thái</label>
            <select id="news-status" name="status">
                <option value="">Tất cả trạng thái</option>
                <option value="draft" <c:if test="${statusFilter eq 'draft'}">selected</c:if>>Bản nháp</option>
                <option value="published" <c:if test="${statusFilter eq 'published'}">selected</c:if>>Đang công khai</option>
                <option value="hidden" <c:if test="${statusFilter eq 'hidden'}">selected</c:if>>Đã ẩn</option>
            </select>
        </div>
        <button type="submit" class="button button-primary">Tìm kiếm</button>
        <c:if test="${not empty q or not empty statusFilter}">
            <a class="button button-outline" href="<c:out value='${newsAdminUrl}' />">Xóa bộ lọc</a>
        </c:if>
    </form>
    <div class="section-heading">
        <h2 id="news-admin-list">Danh sách bài viết</h2>
        <span class="result-count"><c:out value="${fn:length(newsEntries)}" /> bài</span>
    </div>
    <c:choose>
        <c:when test="${empty newsEntries}">
            <div class="empty-state"><p>Không tìm thấy bài viết phù hợp.</p></div>
        </c:when>
        <c:otherwise>
            <div class="table-shell" role="region" aria-labelledby="news-admin-list" tabindex="0">
                <table class="admin-table">
                    <thead>
                        <tr><th scope="col">Tiêu đề</th><th scope="col">Chuyên mục</th><th scope="col">Trạng thái</th><th scope="col">Thao tác</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${newsEntries}">
                            <c:url var="editArticleUrl" value="/admin/news/edit"><c:param name="id" value="${item.id}" /></c:url>
                            <tr>
                                <th scope="row"><a href="<c:out value='${editArticleUrl}' />"><c:out value="${item.input.title}" /></a></th>
                                <td><c:out value="${item.input.category}" /></td>
                                <td><c:out value="${item.statusLabel}" /></td>
                                <td>
                                    <div class="row-actions">
                                        <a class="button button-outline button-small" href="<c:out value='${editArticleUrl}' />"
                                           aria-label="Sửa bài <c:out value='${item.input.title}' />">Sửa</a>
                                        <c:if test="${item.published}">
                                            <c:url var="publicArticleUrl" value="/news/article"><c:param name="slug" value="${item.slug}" /></c:url>
                                            <a class="button button-outline button-small" href="<c:out value='${publicArticleUrl}' />"
                                               aria-label="Xem bài <c:out value='${item.input.title}' />">Xem bài</a>
                                        </c:if>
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
