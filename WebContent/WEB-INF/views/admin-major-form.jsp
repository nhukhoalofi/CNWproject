<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="${editing ? 'Cập nhật ngành đào tạo' : 'Thêm ngành đào tạo'}" />
<c:set var="activePage" value="admin" />
<%@ include file="fragments/header.jspf" %>
<c:url var="submitUrl" value="${editing ? '/admin/majors/update' : '/admin/majors/create'}" />
<div class="page-intro">
    <div class="wrap">
        <a class="breadcrumb" href="<c:out value='${adminMajorsUrl}' />"><span aria-hidden="true">←</span> Danh sách quản lý</a>
        <h1><c:out value="${pageTitle}" /></h1>
        <p>Các trường thông tin đều bắt buộc, ngoại trừ tùy chọn nổi bật.</p>
    </div>
</div>
<div class="wrap section form-layout">
    <div class="content-panel">
        <c:if test="${not empty error}"><p class="message message-error" role="alert"><c:out value="${error}" /></p></c:if>
        <form class="stack-form" action="<c:out value='${submitUrl}' />" method="post" aria-label="<c:out value='${pageTitle}' />">
            <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}' />">
            <c:if test="${editing}"><input type="hidden" name="id" value="<c:out value='${form.id}' />"></c:if>
            <div class="form-row">
                <div class="field">
                    <label for="code">Mã ngành</label>
                    <input id="code" name="code" maxlength="20" aria-describedby="code-help" required value="<c:out value='${form.code}' />">
                    <small id="code-help">Tối đa 20 ký tự. Dùng chữ, số, dấu chấm, gạch ngang hoặc gạch dưới.</small>
                </div>
                <div class="field">
                    <label for="name">Tên ngành</label>
                    <input id="name" name="name" maxlength="150" required value="<c:out value='${form.name}' />">
                </div>
            </div>
            <div class="field">
                <label for="department-id">Khoa đào tạo</label>
                <select id="department-id" name="departmentId" required>
                    <option value="">Chọn khoa</option>
                    <c:forEach var="department" items="${departments}">
                        <c:set var="departmentOptionId">${department.id}</c:set>
                        <option value="<c:out value='${departmentOptionId}' />" <c:if test="${form.departmentId eq departmentOptionId}">selected</c:if>><c:out value="${department.name}" /></option>
                    </c:forEach>
                </select>
            </div>
            <div class="field">
                <label for="description">Giới thiệu ngắn</label>
                <textarea id="description" name="description" maxlength="500" rows="3" required><c:out value="${form.description}" /></textarea>
            </div>
            <div class="field">
                <label for="curriculum">Chương trình đào tạo</label>
                <textarea id="curriculum" name="curriculum" maxlength="4000" rows="4" required><c:out value="${form.curriculum}" /></textarea>
            </div>
            <div class="field">
                <label for="knowledge">Kiến thức và kỹ năng</label>
                <textarea id="knowledge" name="knowledge" maxlength="4000" rows="4" required><c:out value="${form.knowledge}" /></textarea>
            </div>
            <div class="field">
                <label for="careers">Cơ hội nghề nghiệp</label>
                <textarea id="careers" name="careers" maxlength="4000" rows="4" required><c:out value="${form.careers}" /></textarea>
            </div>
            <label class="checkbox-field" for="featured">
                <input id="featured" name="featured" type="checkbox" value="true" <c:if test="${form.featured}">checked</c:if>>
                Đưa vào danh sách ngành nổi bật trên trang chủ
            </label>
            <div class="actions">
                <button class="button button-primary" type="submit"><c:choose><c:when test="${editing}">Lưu thay đổi</c:when><c:otherwise>Thêm ngành</c:otherwise></c:choose></button>
                <a class="button button-outline" href="<c:out value='${adminMajorsUrl}' />">Hủy</a>
            </div>
        </form>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
