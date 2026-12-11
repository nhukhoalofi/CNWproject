<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Đăng ký" />
<c:set var="activePage" value="register" />
<%@ include file="fragments/header.jspf" %>
<c:url var="authCampus" value="/assets/images/campus-2007.webp" />
<div class="wrap section auth-layout">
    <section class="content-panel" aria-labelledby="register-title">
        <h1 id="register-title">Đăng ký tài khoản</h1>
        <p>Tạo tài khoản để lưu những ngành bạn muốn tìm hiểu thêm.</p>
        <c:if test="${not empty error}"><p class="message message-error" role="alert"><c:out value="${error}" /></p></c:if>
        <form class="stack-form" action="<c:out value='${registerUrl}' />" method="post">
            <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}' />">
            <div class="field">
                <label for="full-name">Họ và tên</label>
                <input id="full-name" name="name" autocomplete="name" minlength="2" maxlength="100" required value="<c:out value='${form.name}' />">
            </div>
            <div class="field">
                <label for="email">Email</label>
                <input id="email" name="email" type="email" autocomplete="username" maxlength="254" required value="<c:out value='${form.email}' />">
            </div>
            <div class="field">
                <label for="password">Mật khẩu</label>
                <input id="password" name="password" type="password" autocomplete="new-password" minlength="8" maxlength="128" aria-describedby="password-help" required>
                <small id="password-help">Mật khẩu cần ít nhất 8 ký tự.</small>
            </div>
            <div class="field">
                <label for="confirm-password">Nhập lại mật khẩu</label>
                <input id="confirm-password" name="confirmPassword" type="password" autocomplete="new-password" minlength="8" maxlength="128" required>
            </div>
            <button class="button button-primary" type="submit">Đăng ký</button>
        </form>
        <p class="form-footnote">Đã có tài khoản? <a href="<c:out value='${loginUrl}' />">Đăng nhập</a></p>
    </section>
    <figure class="auth-photo">
        <img src="<c:out value='${authCampus}' />" alt="Nhà chính Trường Đại học Bách khoa nhìn qua hàng cây trong sân" width="1280" height="960" loading="lazy" decoding="async">
        <figcaption>Nhà chính Trường Đại học Bách khoa, 2007</figcaption>
    </figure>
</div>
<%@ include file="fragments/footer.jspf" %>
