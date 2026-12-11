<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Khuôn viên và giảng đường" />
<c:set var="activePage" value="facilities" />
<%@ include file="fragments/header.jspf" %>
<c:url var="groundsImage" value="/assets/images/dut-khuon-vien-xanh.webp" />
<c:url var="lectureImage" value="/assets/images/dut-giang-duong.webp" />
<c:url var="mainBuildingImage" value="/assets/images/campus-2007.webp" />
<c:url var="zoneFImage" value="/assets/images/campus-f.webp" />
<div class="campus-page campus-facilities">
    <div class="wrap campus-intro campus-facility-mast">
        <h1><c:out value="${pageTitle}" /></h1>
        <p>Xem các góc khuôn viên, dãy nhà giảng dạy, văn phòng khoa ở khu A và hồ cảnh quan khu F.</p>
    </div>
    <div class="wrap campus-tour">
        <section id="khuon-vien" aria-labelledby="grounds-title" tabindex="-1">
            <figure class="campus-figure campus-tour-panorama">
                <img src="<c:out value='${groundsImage}' />" alt="Thảm cỏ và hàng cây bao quanh biểu tượng chữ DUT trong khuôn viên" width="1360" height="1020" fetchpriority="high">
            </figure>
            <div class="campus-tour-intro">
                <h2 id="grounds-title">Khuôn viên trường</h2>
                <p>Từ lối vào trên đường Nguyễn Lương Bằng, các lối đi dưới hàng cây dẫn đến những dãy giảng đường và khoảng sân chung.</p>
                <a class="campus-link" href="<c:out value='${facilitiesMapUrl}' />">Xem sơ đồ khuôn viên</a>
            </div>
        </section>
        <section id="giang-duong" class="campus-section" aria-labelledby="lecture-title" tabindex="-1">
            <div class="campus-tour-feature campus-lecture-intro">
                <div>
                    <h2 id="lecture-title">Giảng đường và khu hành chính</h2>
                    <p>Các khu B, C, E, F và H bố trí phòng học. Khu A tập trung văn phòng khoa và các bộ phận hỗ trợ sinh viên.</p>
                </div>
                <figure class="campus-figure campus-lecture-photo">
                    <img src="<c:out value='${lectureImage}' />" alt="Dãy giảng đường của DUT nhìn từ sân trường, phía trước có cây xanh" width="1920" height="1078" loading="lazy" decoding="async">
                    <figcaption>Giảng đường nhìn từ khuôn viên</figcaption>
                </figure>
            </div>
            <div class="campus-building-grid">
                <article class="campus-building" id="khu-a" tabindex="-1">
                    <figure class="campus-figure">
                        <img src="<c:out value='${mainBuildingImage}' />" alt="Mặt trước dãy nhà chính DUT phía sau hàng cây" width="1280" height="960" loading="lazy" decoding="async">
                        <figcaption>Nhà chính nhìn từ khuôn viên, 2007</figcaption>
                    </figure>
                    <h3>Khu A</h3>
                    <p>Khu A có các văn phòng khoa và bộ phận hỗ trợ thủ tục hành chính cho sinh viên.</p>
                </article>
                <article class="campus-building" id="khu-f" tabindex="-1">
                    <figure class="campus-figure">
                        <img src="<c:out value='${zoneFImage}' />" alt="Hồ cảnh quan ở khu F nhìn từ trên cao" width="640" height="480" loading="lazy" decoding="async">
                        <figcaption>Hồ cảnh quan khu F, 2006</figcaption>
                    </figure>
                    <h3>Khu F</h3>
                    <p>Ngoài các phòng học, khu F có hội trường dùng cho các buổi sinh hoạt và sự kiện của trường.</p>
                </article>
            </div>
        </section>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
