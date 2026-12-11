<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Sơ đồ khuôn viên" />
<c:set var="activePage" value="facilities" />
<%@ include file="fragments/header.jspf" %>
<div class="campus-page campus-facilities">
    <div class="wrap campus-intro campus-facility-mast">
        <h1 id="campus-map-title"><c:out value="${pageTitle}" /></h1>
        <p>Chọn một điểm trên sơ đồ để xem chức năng và hình ảnh của khu đó.</p>
    </div>
    <div class="wrap campus-tour">
        <section id="so-do" aria-labelledby="campus-map-title" tabindex="-1">
            <div class="campus-map-layout">
                <figure class="campus-map-figure">
                    <div class="campus-map-canvas" role="group" aria-label="Sơ đồ các khu trong trường" aria-describedby="campus-map-caption">
                        <div class="campus-map-path campus-map-path-main" aria-hidden="true"></div>
                        <div class="campus-map-path campus-map-path-cross" aria-hidden="true"></div>
                        <div class="campus-map-path campus-map-path-street" aria-hidden="true"></div>
                        <span class="campus-map-road-name" aria-hidden="true">Nguyễn Lương Bằng</span>
                        <ul class="campus-map-points" role="list">
                            <li class="campus-map-point campus-map-point-entry"><a href="<c:out value='${facilitiesGalleryUrl}' />#khuon-vien" aria-label="Cổng chính đường Nguyễn Lương Bằng">Cổng chính</a></li>
                            <li class="campus-map-point campus-map-point-library"><a href="<c:out value='${facilitiesLibraryUrl}' />#thu-vien" aria-label="Khu R, thư viện và học liệu">R<span class="campus-map-detail">Thư viện</span></a></li>
                            <li class="campus-map-point campus-map-point-b"><a href="<c:out value='${facilitiesGalleryUrl}' />#giang-duong" aria-label="Khu B, giảng đường">B</a></li>
                            <li class="campus-map-point campus-map-point-f"><a href="<c:out value='${facilitiesGalleryUrl}' />#khu-f" aria-label="Khu F, giảng đường và hội trường">F<span class="campus-map-detail">Hội trường</span></a></li>
                            <li class="campus-map-point campus-map-point-a"><a href="<c:out value='${facilitiesGalleryUrl}' />#khu-a" aria-label="Khu A, hành chính và văn phòng khoa">A<span class="campus-map-detail">Hành chính</span></a></li>
                            <li class="campus-map-point campus-map-point-lab"><a href="<c:out value='${facilitiesLabsUrl}' />#phong-thi-nghiem" aria-label="Khu D và các không gian thực hành">D<span class="campus-map-detail">Thí nghiệm</span></a></li>
                            <li class="campus-map-point campus-map-point-s"><a href="<c:out value='${facilitiesUrl}' />#toa-nha-thong-minh" aria-label="Khu S, tòa nhà thông minh">S<span class="campus-map-detail">Hiệu bộ</span></a></li>
                            <li class="campus-map-point campus-map-point-e"><a href="<c:out value='${facilitiesGalleryUrl}' />#giang-duong" aria-label="Khu E và C, giảng đường">E · C</a></li>
                        </ul>
                    </div>
                    <figcaption id="campus-map-caption">Sơ đồ do nhóm đồ án vẽ theo bố trí của DUT. Vị trí mang tính tương đối.</figcaption>
                </figure>
                <nav class="campus-map-guide" aria-label="Các khu trên sơ đồ">
                    <a href="<c:out value='${facilitiesGalleryUrl}' />#khu-a"><span>A</span> Hành chính và văn phòng khoa</a>
                    <a href="<c:out value='${facilitiesGalleryUrl}' />#giang-duong"><span>B · C · E · H</span> Các dãy giảng đường</a>
                    <a href="<c:out value='${facilitiesGalleryUrl}' />#khu-f"><span>F</span> Giảng đường và hội trường</a>
                    <a href="<c:out value='${facilitiesLibraryUrl}' />#thu-vien"><span>R</span> Thư viện và học liệu</a>
                    <a href="<c:out value='${facilitiesUrl}' />#toa-nha-thong-minh"><span>S</span> Tòa nhà thông minh</a>
                    <a href="<c:out value='${facilitiesLabsUrl}' />#phong-thi-nghiem"><span>D · G · I · K · M</span> Thí nghiệm và thực hành</a>
                </nav>
            </div>
        </section>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
