<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="editing" value="${not empty entry}" />
<c:set var="pageTitle" value="${editing ? 'Cập nhật bài viết' : 'Viết bài mới'}" />
<c:set var="activePage" value="adminNews" />
<%@ include file="fragments/header.jspf" %>
<c:url var="newsAdminUrl" value="/admin/news" />
<c:url var="submitUrl" value="${editing ? '/admin/news/update' : '/admin/news/create'}" />
<div class="page-intro">
    <div class="wrap detail-intro">
        <div>
            <a class="breadcrumb" href="<c:out value='${newsAdminUrl}' />"><span aria-hidden="true">←</span> Quản trị tin tức</a>
            <h1><c:out value="${pageTitle}" /></h1>
            <c:choose>
                <c:when test="${editing}"><p>Trạng thái bài viết <strong><c:out value="${entry.statusLabel}" /></strong></p></c:when>
                <c:otherwise><p>Bài viết mới được lưu vào bản nháp để bạn xem lại trước khi đăng.</p></c:otherwise>
            </c:choose>
        </div>
        <c:if test="${editing and entry.published}">
            <c:url var="publicArticleUrl" value="/news/article"><c:param name="slug" value="${entry.slug}" /></c:url>
            <a class="button button-outline" href="<c:out value='${publicArticleUrl}' />">Xem bài công khai</a>
        </c:if>
    </div>
</div>
<div class="wrap section form-layout">
    <div class="content-panel">
        <c:if test="${not empty error}"><p class="message message-error" role="alert"><c:out value="${error}" /></p></c:if>
        <form class="stack-form" action="<c:out value='${submitUrl}' />" method="post" aria-label="Nội dung bài viết">
            <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}' />">
            <c:if test="${editing}">
                <input type="hidden" name="id" value="<c:out value='${entry.id}' />">
                <input type="hidden" name="version" value="<c:out value='${entry.version}' />">
            </c:if>
            <div class="field">
                <label for="news-title">Tiêu đề</label>
                <input id="news-title" name="title" maxlength="200" required value="<c:out value='${form.title}' />">
            </div>
            <div class="form-row">
                <div class="field">
                    <label for="news-slug">Mã đường dẫn</label>
                    <c:choose>
                        <c:when test="${editing}">
                            <input id="news-slug" readonly value="<c:out value='${entry.slug}' />">
                        </c:when>
                        <c:otherwise>
                            <input id="news-slug" name="slug" maxlength="100" pattern="[a-z0-9]+(?:-[a-z0-9]+)*" required
                                   value="<c:out value='${slug}' />" aria-describedby="news-slug-help">
                            <small id="news-slug-help">Dùng chữ thường không dấu, số và dấu gạch ngang giữa các từ. Mã này cố định sau khi tạo bài.</small>
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="field">
                    <label for="news-category">Chuyên mục</label>
                    <input id="news-category" name="category" maxlength="80" required value="<c:out value='${form.category}' />">
                </div>
            </div>
            <div class="field">
                <label for="news-summary">Tóm tắt</label>
                <textarea id="news-summary" name="summary" maxlength="500" rows="3" required><c:out value="${form.summary}" /></textarea>
            </div>
            <div class="form-row">
                <div class="field">
                    <label for="news-image">Ảnh đại diện</label>
                    <select id="news-image" name="image" required>
                        <option value="">Chọn ảnh trong dự án</option>
                        <c:forEach var="photo" items="${newsImages}">
                            <option value="<c:out value='${photo}' />" <c:if test="${form.image eq photo}">selected</c:if>>
                                <c:out value="${fn:substringAfter(photo, '/assets/images/')}" />
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="field">
                    <label for="news-image-alt">Mô tả ảnh</label>
                    <input id="news-image-alt" name="imageAlt" maxlength="200" required value="<c:out value='${form.imageAlt}' />">
                </div>
            </div>
            <div class="field">
                <label for="news-source">Nguồn tin</label>
                <input id="news-source" name="source" maxlength="200" required value="<c:out value='${form.source}' />">
            </div>
            <div class="field">
                <label for="news-body">Nội dung</label>
                <textarea id="news-body" name="body" maxlength="12000" rows="10" required aria-describedby="news-body-help"><c:out value="${form.body}" /></textarea>
                <small id="news-body-help">Để một dòng trống giữa các đoạn.</small>
            </div>
            <div class="actions">
                <button type="submit" class="button button-primary"><c:out value="${editing ? 'Lưu thay đổi' : 'Lưu bản nháp'}" /></button>
                <a class="button button-outline" href="<c:out value='${newsAdminUrl}' />">Về danh sách</a>
            </div>
        </form>
    </div>
    <c:if test="${editing and empty error}">
        <c:url var="publicationUrl" value="${entry.published ? '/admin/news/unpublish' : '/admin/news/publish'}" />
        <section class="content-panel" aria-labelledby="news-publication-title">
            <h2 id="news-publication-title">Hiển thị trên website</h2>
            <p><c:out value="${entry.published ? 'Bài viết đang hiển thị công khai. Khi ẩn bài, nội dung vẫn được lưu.' : 'Hãy lưu nội dung trước khi công khai bài viết.'}" /></p>
            <form class="actions" action="<c:out value='${publicationUrl}' />" method="post">
                <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}' />">
                <input type="hidden" name="id" value="<c:out value='${entry.id}' />">
                <input type="hidden" name="version" value="<c:out value='${entry.version}' />">
                <button type="submit" class="button ${entry.published ? 'button-danger-outline' : 'button-primary'}">
                    <c:out value="${entry.published ? 'Ẩn bài viết' : 'Công khai bài viết'}" />
                </button>
            </form>
        </section>
    </c:if>
</div>
<%@ include file="fragments/footer.jspf" %>
