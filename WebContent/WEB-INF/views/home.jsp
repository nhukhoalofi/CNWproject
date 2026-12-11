<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Trang chủ" />
<c:set var="activePage" value="home" />
<%@ include file="fragments/header.jspf" %>
<c:url var="campusImage" value="/assets/images/campus.webp" />
<c:url var="lectureHallImage" value="/assets/images/dut-giang-duong.webp" />
<c:url var="smartCampusImage" value="/assets/images/dut-smart-campus.webp" />
<c:url var="campusGardenImage" value="/assets/images/dut-khuon-vien-xanh.webp" />
<section class="portal-hero" aria-labelledby="hero-title" data-campus-gallery>
    <h1 id="hero-title" class="visually-hidden">Trường Đại học Bách khoa, Đại học Đà Nẵng</h1>
    <div class="portal-photo-strip">
        <figure class="portal-slide">
            <img src="<c:out value='${campusImage}' />" alt="Hàng phượng đỏ bên dãy nhà trong khuôn viên Trường Đại học Bách khoa" width="1600" height="1066" fetchpriority="high">
            <figcaption class="visually-hidden">Hàng phượng trong khuôn viên DUT, 2023</figcaption>
        </figure>
        <figure class="portal-slide portal-slide-lecture" hidden>
            <img src="<c:out value='${lectureHallImage}' />" alt="Giảng đường Trường Đại học Bách khoa nhìn từ sân trường dưới tán cây" width="1920" height="1078" loading="lazy" decoding="async">
        </figure>
        <figure class="portal-slide portal-slide-building" hidden>
            <img src="<c:out value='${smartCampusImage}' />" alt="Tòa nhà Smart Campus với mặt kính xanh cạnh các dãy giảng đường DUT" width="1680" height="1252" loading="lazy" decoding="async">
        </figure>
        <figure class="portal-slide portal-slide-garden" hidden>
            <img src="<c:out value='${campusGardenImage}' />" alt="Biểu tượng DUT nằm giữa thảm cỏ và hàng cây trong khuôn viên trường" width="1360" height="1020" loading="lazy" decoding="async">
        </figure>
    </div>
</section>
<c:if test="${not empty newsArticles}">
    <section class="dut-news-home" id="tin-tuc" aria-labelledby="dut-news-home-title">
        <div class="wrap section">
            <div class="dut-news-home-heading">
                <h2 id="dut-news-home-title">Tin tức</h2>
                <a class="text-link text-link-arrow" href="<c:out value='${newsUrl}' />">Xem tất cả tin <span class="link-arrow" aria-hidden="true"></span></a>
            </div>
            <div class="dut-news-home-grid">
                <c:forEach var="article" items="${newsArticles}">
                    <c:url var="homeArticleUrl" value="/news/article">
                        <c:param name="slug" value="${article.slug}" />
                    </c:url>
                    <c:url var="homeArticleImage" value="${article.image}" />
                    <article class="dut-news-home-card">
                        <a class="dut-news-home-link" href="<c:out value='${homeArticleUrl}' />">
                            <img class="dut-news-image" src="<c:out value='${homeArticleImage}' />" alt="" loading="lazy" decoding="async">
                            <div class="dut-news-home-copy">
                                <p class="dut-news-meta"><span><c:out value="${article.category}" /></span><time datetime="<c:out value='${article.date}' />"><c:out value="${article.displayDate}" /></time></p>
                                <h3><c:out value="${article.title}" /></h3>
                            </div>
                        </a>
                    </article>
                </c:forEach>
            </div>
        </div>
    </section>
</c:if>
<section class="portal-overview" id="gioi-thieu" aria-labelledby="overview-title" tabindex="-1">
    <div class="wrap portal-overview-inner">
        <h2 id="overview-title">Bách khoa Đà Nẵng</h2>
        <p>Trường Đại học Bách khoa là thành viên của Đại học Đà Nẵng, đào tạo và nghiên cứu trong các lĩnh vực kỹ thuật và công nghệ. Tìm hiểu lịch sử, sứ mạng và các dấu mốc của trường.</p>
        <a class="text-link text-link-arrow" href="<c:out value='${aboutUrl}' />">Tìm hiểu về trường <span class="link-arrow" aria-hidden="true"></span></a>
    </div>
</section>
<section class="portal-academics" id="dao-tao" aria-labelledby="featured-title" tabindex="-1">
    <div class="wrap section portal-academic-inner">
        <div class="portal-academic-intro">
            <h2 id="featured-title">Ngành đào tạo nổi bật</h2>
            <p>Tìm theo tên hoặc mã ngành để xem thông tin đào tạo và hướng nghề nghiệp.</p>
            <form class="portal-academic-search" action="<c:out value='${majorsUrl}' />" method="get" role="search" aria-label="Tra cứu trong khối đào tạo">
                <label for="home-major-query" class="visually-hidden">Tên hoặc mã ngành</label>
                <input id="home-major-query" name="q" type="search" placeholder="Nhập tên hoặc mã ngành" maxlength="100" required>
                <button class="button portal-hero-button" type="submit">Tìm ngành</button>
            </form>
            <a class="text-link text-link-arrow" href="<c:out value='${departmentsUrl}' />">Danh sách khoa <span class="link-arrow" aria-hidden="true"></span></a>
        </div>
        <div class="portal-academic-catalog">
            <c:choose>
                <c:when test="${empty majors}">
                    <div class="empty-state"><p>Hiện chưa có ngành được đánh dấu nổi bật.</p></div>
                </c:when>
                <c:otherwise><%@ include file="fragments/major-list.jspf" %></c:otherwise>
            </c:choose>
            <a class="text-link text-link-arrow" href="<c:out value='${majorsUrl}' />">Xem tất cả ngành <span class="link-arrow" aria-hidden="true"></span></a>
        </div>
    </div>
</section>
<%@ include file="fragments/dut-campus.jspf" %>
<a class="portal-back-top" href="#dau-trang" aria-label="Về đầu trang"><span aria-hidden="true"></span></a>
<%@ include file="fragments/footer.jspf" %>
