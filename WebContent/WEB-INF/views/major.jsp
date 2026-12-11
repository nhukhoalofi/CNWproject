<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<fmt:setLocale value="vi_VN" />
<c:set var="pageTitle" value="${major.name}" />
<c:set var="activePage" value="majors" />
<%@ include file="fragments/header.jspf" %>
<c:url var="facultyUrl" value="/majors">
    <c:param name="department" value="${major.department.id}" />
</c:url>
<c:url var="majorPageUrl" value="/major" />
<div class="page-intro">
    <div class="wrap detail-intro">
        <div>
            <a class="breadcrumb" href="<c:out value='${majorsUrl}' />"><span aria-hidden="true">←</span> Danh sách ngành</a>
            <h1><c:out value="${major.name}" /></h1>
            <div class="detail-meta">
                <span>Mã xét tuyển <strong><c:out value="${major.code}" /></strong></span>
                <a href="<c:out value='${facultyUrl}' />"><c:out value="${major.department.name}" /></a>
            </div>
            <c:if test="${not empty curricula}">
                <a class="detail-curriculum-link" href="#khung-chuong-trinh">Xem học phần theo học kỳ <span aria-hidden="true">↓</span></a>
            </c:if>
            <c:if test="${not empty admissionScores}">
                <a class="detail-curriculum-link" href="#diem-chuan">Điểm chuẩn <c:out value="${admissionScores[0].year}" /> <span aria-hidden="true">↓</span></a>
            </c:if>
        </div>
        <c:choose>
            <c:when test="${empty currentUser}">
                <a class="button button-outline" href="<c:out value='${loginUrl}' />">Đăng nhập để lưu ngành</a>
            </c:when>
            <c:otherwise>
                <form action="<c:out value='${favoritesUrl}' />" method="post">
                    <input type="hidden" name="csrfToken" value="<c:out value='${csrfToken}' />">
                    <input type="hidden" name="majorId" value="<c:out value='${major.id}' />">
                    <input type="hidden" name="source" value="detail">
                    <c:choose>
                        <c:when test="${saved}"><button class="button button-outline" name="action" value="remove" type="submit">Bỏ lưu ngành</button></c:when>
                        <c:otherwise><button class="button button-primary" name="action" value="add" type="submit">Lưu ngành quan tâm</button></c:otherwise>
                    </c:choose>
                </form>
            </c:otherwise>
        </c:choose>
    </div>
</div>
<div class="wrap section info-grid">
    <section class="content-panel panel-wide" aria-labelledby="overview-title">
        <h2 id="overview-title">Tổng quan</h2>
        <p class="multiline"><c:out value="${major.summary}" /></p>
    </section>
    <section class="content-panel panel-wide" id="diem-chuan" aria-labelledby="admission-score-title">
        <c:choose>
            <c:when test="${empty admissionScores}">
                <h2 id="admission-score-title">Điểm chuẩn</h2>
                <p class="catalog-note">Chưa có điểm chuẩn công bố cho mã xét tuyển này trong danh mục.</p>
            </c:when>
            <c:otherwise>
                <h2 id="admission-score-title">Điểm chuẩn <c:out value="${admissionScores[0].year}" /></h2>
                <p class="curriculum-note">Điểm trúng tuyển đại học chính quy đợt 1 theo từng phương thức, trên thang 30.</p>
                <dl class="admission-score-list">
                    <c:forEach var="admissionScore" items="${admissionScores}">
                        <div>
                            <dt><c:out value="${admissionScore.method}" /></dt>
                            <dd><strong><fmt:formatNumber value="${admissionScore.score}" minFractionDigits="2" maxFractionDigits="2" /></strong> <span>/ 30</span></dd>
                            <c:if test="${not empty admissionScore.note}">
                                <dd class="curriculum-note"><c:out value="${admissionScore.note}" /></dd>
                            </c:if>
                        </div>
                    </c:forEach>
                </dl>
                <p class="curriculum-note">Dữ liệu công bố của Đại học Đà Nẵng và Trường Đại học Bách khoa.</p>
            </c:otherwise>
        </c:choose>
    </section>
    <section class="content-panel panel-wide" id="khung-chuong-trinh" aria-labelledby="curriculum-title" tabindex="-1">
        <h2 id="curriculum-title">Khung chương trình đào tạo</h2>
        <c:choose>
            <c:when test="${empty curricula}">
                <p>Chưa có khung chương trình đầy đủ theo học kỳ cho mã xét tuyển này.</p>
                <c:if test="${empty admissionScores}">
                    <p class="multiline curriculum-note"><c:out value="${major.curriculum}" /></p>
                </c:if>
            </c:when>
            <c:otherwise>
                <form class="curriculum-filter" method="get" action="<c:out value='${majorPageUrl}' />#khung-chuong-trinh">
                    <input type="hidden" name="id" value="<c:out value='${major.id}' />">
                    <div>
                        <label for="curriculum-cohort">Khóa tuyển sinh</label>
                        <select id="curriculum-cohort" name="cohort">
                            <c:forEach var="cohort" items="${curriculumCohorts}">
                                <option value="<c:out value='${cohort}' />" <c:if test="${selectedCohort eq cohort}">selected</c:if>>Khóa <c:out value="${cohort}" /></option>
                            </c:forEach>
                        </select>
                    </div>
                    <button type="submit" class="button button-primary">Xem chương trình</button>
                </form>
                <p class="curriculum-note">Chọn khóa để xem chương trình tương ứng và học phần của tất cả học kỳ.</p>
                <c:forEach var="program" items="${curricula}" varStatus="programStatus">
                    <details class="curriculum-program" <c:if test="${programStatus.first}">open</c:if>>
                        <summary class="curriculum-program-title">
                            <span>
                                <strong>Khóa <c:out value="${program.cohort}" /></strong>
                                <c:if test="${program.publicCode}">
                                    <span class="curriculum-code">Mã CTĐT <c:out value="${program.code}" /></span>
                                </c:if>
                            </span>
                            <c:if test="${fn:toLowerCase(fn:trim(program.name)) ne fn:toLowerCase(fn:trim(major.name))}">
                                <span class="curriculum-program-name"><c:out value="${program.name}" /></span>
                            </c:if>
                        </summary>
                        <div class="curriculum-program-body">
                            <dl class="curriculum-facts">
                                <div><dt>Tổng tín chỉ</dt><dd><fmt:formatNumber value="${program.totalCredits}" maxFractionDigits="1" /></dd></div>
                                <c:if test="${not empty program.requiredCredits}">
                                    <div><dt>Tín chỉ bắt buộc</dt><dd><fmt:formatNumber value="${program.requiredCredits}" maxFractionDigits="1" /></dd></div>
                                </c:if>
                                <c:if test="${not empty program.electiveCredits}">
                                    <div><dt>Tín chỉ tự chọn</dt><dd><fmt:formatNumber value="${program.electiveCredits}" maxFractionDigits="1" /></dd></div>
                                </c:if>
                                <div><dt>Số học kỳ</dt><dd><c:out value="${program.semesterCount}" /></dd></div>
                                <c:if test="${not empty program.language}">
                                    <div><dt>Ngôn ngữ đào tạo</dt><dd><c:out value="${program.language}" /></dd></div>
                                </c:if>
                            </dl>
                            <p class="curriculum-note">Dữ liệu từ <c:out value="${program.sourceTitle}" />.</p>
                            <div class="curriculum-semesters">
                                <c:forEach var="semester" items="${program.semesters}">
                                    <c:set var="semesterLabel"><c:choose><c:when test="${semester.number eq 0}">Học phần chưa ghi học kỳ</c:when><c:otherwise>Học kỳ <c:out value="${semester.number}" /></c:otherwise></c:choose></c:set>
                                    <details class="curriculum-semester" open>
                                        <summary class="curriculum-semester-title">
                                            <span><c:out value="${semesterLabel}" /></span>
                                            <span class="curriculum-course-count"><c:out value="${fn:length(semester.courses)}" /> học phần</span>
                                        </summary>
                                        <table class="curriculum-table">
                                            <caption class="visually-hidden">
                                                <c:out value="${semesterLabel}" />
                                                <c:if test="${program.publicCode}"> · Mã CTĐT <c:out value="${program.code}" /></c:if>
                                            </caption>
                                            <thead>
                                                <tr>
                                                    <th scope="col">Mã học phần</th>
                                                    <th scope="col">Tên học phần</th>
                                                    <th scope="col">Tín chỉ</th>
                                                    <th scope="col">Nhóm</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <c:forEach var="course" items="${semester.courses}">
                                                    <tr>
                                                        <td><c:out value="${empty course.code ? '—' : course.code}" /></td>
                                                        <td><c:out value="${course.name}" /></td>
                                                        <td><fmt:formatNumber value="${course.credits}" maxFractionDigits="1" /></td>
                                                        <td><c:out value="${course.elective ? 'Tự chọn' : 'Bắt buộc'}" /></td>
                                                    </tr>
                                                </c:forEach>
                                            </tbody>
                                        </table>
                                    </details>
                                </c:forEach>
                            </div>
                        </div>
                    </details>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </section>
    <section class="content-panel" aria-labelledby="knowledge-title">
        <h2 id="knowledge-title">Kiến thức và kỹ năng</h2>
        <p class="multiline"><c:out value="${major.knowledge}" /></p>
    </section>
    <section class="content-panel" aria-labelledby="career-title">
        <h2 id="career-title">Cơ hội nghề nghiệp</h2>
        <p class="multiline"><c:out value="${major.career}" /></p>
    </section>
</div>
<%@ include file="fragments/footer.jspf" %>
