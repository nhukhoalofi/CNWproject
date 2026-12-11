<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Tin tức" />
<c:set var="activePage" value="news" />
<%@ include file="fragments/header.jspf" %>
<section class="wrap section dut-news-page" aria-labelledby="dut-news-page-title">
    <div class="dut-news-index-heading">
        <a class="breadcrumb" href="<c:out value='${homeUrl}' />"><span aria-hidden="true">←</span> Trang chủ</a>
        <h1 id="dut-news-page-title">Tin tức</h1>
    </div>
    <c:choose>
        <c:when test="${empty newsArticles}">
            <div class="empty-state"><p>Hiện chưa có bài viết.</p></div>
        </c:when>
        <c:otherwise>
            <ul class="dut-news-index" role="list">
                <c:forEach var="item" items="${newsArticles}" varStatus="itemStatus">
                    <c:url var="articleUrl" value="/news/article">
                        <c:param name="slug" value="${item.slug}" />
                    </c:url>
                    <li class="dut-news-card<c:if test='${itemStatus.first}'> dut-news-card-lead</c:if>">
                        <article>
                            <a class="dut-news-card-link" href="<c:out value='${articleUrl}' />" aria-labelledby="dut-news-item-${itemStatus.count}">
                                <c:url var="articleImageUrl" value="${item.image}" />
                                <img class="dut-news-image" src="<c:out value='${articleImageUrl}' />" alt="<c:out value='${item.imageAlt}' />" loading="${itemStatus.first ? 'eager' : 'lazy'}" decoding="async">
                                <div class="dut-news-card-copy">
                                    <p class="dut-news-meta">
                                        <span><c:out value="${item.category}" /></span>
                                        <time datetime="<c:out value='${item.date}' />"><c:out value="${item.displayDate}" /></time>
                                    </p>
                                    <h2 id="dut-news-item-${itemStatus.count}"><c:out value="${item.title}" /></h2>
                                    <p class="dut-news-summary"><c:out value="${item.summary}" /></p>
                                    <span class="dut-news-card-more" aria-hidden="true">Đọc bài <span class="link-arrow"></span></span>
                                </div>
                            </a>
                        </article>
                    </li>
                </c:forEach>
            </ul>
        </c:otherwise>
    </c:choose>
</section>
<%@ include file="fragments/footer.jspf" %>
