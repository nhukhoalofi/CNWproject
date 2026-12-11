<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Cơ sở vật chất" />
<c:set var="activePage" value="facilities" />
<%@ include file="fragments/header.jspf" %>
<c:url var="smartCampusImage" value="/assets/images/dut-smart-campus.webp" />
<c:url var="smartBuildingPhoto" value="/assets/images/dut-toa-s-2026.webp" />
<div class="campus-page campus-facilities">
    <div class="wrap campus-intro campus-facility-mast">
        <h1><c:out value="${pageTitle}" /></h1>
        <p>Khám phá các không gian học tập, thực hành và làm việc tại 54 Nguyễn Lương Bằng, Đà Nẵng.</p>
    </div>
    <div class="wrap campus-tour">
        <section id="khuon-vien" aria-labelledby="grounds-title" tabindex="-1">
            <figure class="campus-figure campus-tour-panorama">
                <img src="<c:out value='${smartCampusImage}' />" alt="Smart Campus và các dãy nhà học nhìn từ khuôn viên" width="1680" height="1252" fetchpriority="high">
            </figure>
            <div class="campus-tour-intro">
                <h2 id="grounds-title">Các không gian trong trường</h2>
                <p>Từ cổng chính trên đường Nguyễn Lương Bằng, sinh viên đi theo trục đường nội bộ đến thư viện, các dãy phòng học và khu hiệu bộ.</p>
                <a class="campus-link" href="<c:out value='${contactUrl}' />">Xem thông tin liên hệ</a>
            </div>
        </section>
        <section id="toa-nha-thong-minh" class="campus-section campus-tour-feature" aria-labelledby="smart-building-title" tabindex="-1">
            <figure class="campus-figure campus-smart-building-photo">
                <img src="<c:out value='${smartBuildingPhoto}' />" alt="Tòa nhà S của DUT nhìn từ đường nội bộ trong khuôn viên" width="960" height="1280" loading="lazy" decoding="async">
                <figcaption>Tòa nhà S, tháng 2 năm 2026</figcaption>
            </figure>
            <div>
                <h2 id="smart-building-title">Khu S · Tòa nhà thông minh</h2>
                <p>Tòa nhà S là một phần của khu Smart Campus. Tòa nhà bố trí khu hiệu bộ, phòng chức năng, phòng học và phòng hội thảo.</p>
            </div>
        </section>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
