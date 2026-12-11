<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="${newsArticle.title}" />
<c:set var="activePage" value="news" />
<%@ include file="fragments/header.jspf" %>
<c:url var="articleIndexUrl" value="/news" />
<c:url var="articlePhotoUrl" value="${newsArticle.image}" />
<article class="wrap section dut-news-article" aria-labelledby="dut-news-article-title">
    <header class="dut-news-article-header">
        <a class="breadcrumb" href="<c:out value='${articleIndexUrl}' />"><span aria-hidden="true">←</span> Tin tức</a>
        <h1 id="dut-news-article-title"><c:out value="${newsArticle.title}" /></h1>
        <p class="dut-news-meta">
            <span><c:out value="${newsArticle.category}" /></span>
            <time datetime="<c:out value='${newsArticle.date}' />"><c:out value="${newsArticle.displayDate}" /></time>
        </p>
        <p class="dut-news-article-summary"><c:out value="${newsArticle.summary}" /></p>
    </header>
    <figure class="dut-news-article-photo">
        <img class="dut-news-image" src="<c:out value='${articlePhotoUrl}' />" alt="<c:out value='${newsArticle.imageAlt}' />" fetchpriority="high">
    </figure>
    <div class="dut-news-article-body">
        <c:forEach var="paragraph" items="${newsArticle.paragraphs}">
            <p><c:out value="${paragraph}" /></p>
        </c:forEach>
        <footer class="dut-news-source"><strong>Nguồn tin</strong> <c:out value="${newsArticle.source}" /></footer>
        <p class="dut-news-article-return"><a class="text-link" href="<c:out value='${articleIndexUrl}' />"><span aria-hidden="true">←</span> Về danh sách tin</a></p>
    </div>
</article>
<%@ include file="fragments/footer.jspf" %>
