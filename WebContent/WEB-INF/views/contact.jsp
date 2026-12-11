<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Liên hệ" />
<c:set var="activePage" value="contact" />
<%@ include file="fragments/header.jspf" %>
<c:url var="contactImage" value="/assets/images/campus-f.webp" />
<div class="campus-page campus-contact">
    <div class="wrap campus-mast campus-split">
        <div class="campus-intro">
            <h1>Liên hệ</h1>
            <address class="campus-address">
                <dl class="campus-contact-list">
                    <div><dt>Địa chỉ</dt><dd>54 Nguyễn Lương Bằng, phường Liên Chiểu, thành phố Đà Nẵng</dd></div>
                    <div><dt>Điện thoại</dt><dd><a href="tel:+842363842308">0236 384 2308</a></dd></div>
                    <div><dt>Email</dt><dd>tchc.dhbk@dut.udn.vn</dd></div>
                </dl>
            </address>
        </div>
        <figure class="campus-figure campus-mast-photo">
            <img src="<c:out value='${contactImage}' />" alt="Hồ cảnh quan và các lối đi ở khu F của Trường Đại học Bách khoa" width="640" height="480" fetchpriority="high">
            <figcaption>Khu F năm 2006</figcaption>
        </figure>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
