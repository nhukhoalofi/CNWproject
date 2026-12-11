<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Đăng nhập" />
<c:set var="activePage" value="login" />
<%@ include file="fragments/header.jspf" %>
<c:url var="authCampus" value="/assets/images/campus-2007.webp" />
<div class="wrap section auth-layout">
    <section class="content-panel" aria-labelledby="login-title">
        <h1 id="login-title">Đăng nhập</h1>
        <p>Đăng nhập để xem và cập nhật danh sách ngành bạn quan tâm.</p>
        <c:if test="${not empty error}"><p class="message message-error" role="alert"><c:out value="${error}" /></p></c:if>
        <form class="stack-form" action="<c:out value='${loginUrl}' />" method="post">
            <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}' />">
            <div class="field">
                <label for="email">Email</label>
                <input id="email" name="email" type="email" autocomplete="username" maxlength="254" required value="<c:out value='${form.email}' />">
            </div>
            <div class="field">
                <label for="password">Mật khẩu</label>
                <input id="password" name="password" type="password" autocomplete="current-password" maxlength="128" required>
            </div>
            <button class="button button-primary" type="submit">Đăng nhập</button>
        </form>
        <p class="form-footnote">Chưa có tài khoản? <a href="<c:out value='${registerUrl}' />">Đăng ký</a></p>
    </section>
    <figure class="auth-photo">
        <img src="<c:out value='${authCampus}' />" alt="Nhà chính Trường Đại học Bách khoa nhìn qua hàng cây trong sân" width="1280" height="960" loading="lazy" decoding="async">
        <figcaption>Nhà chính Trường Đại học Bách khoa, 2007</figcaption>
    </figure>
</div>
<%@ include file="fragments/footer.jspf" %>
