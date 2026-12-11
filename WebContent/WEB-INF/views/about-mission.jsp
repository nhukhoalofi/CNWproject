<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Sứ mạng và tầm nhìn" />
<c:set var="activePage" value="about" />
<%@ include file="fragments/header.jspf" %>
<c:url var="innovationImage" value="/assets/images/dut-trien-lam-sinh-vien-2026.webp" />
<div class="campus-page campus-about">
    <div class="wrap campus-mast campus-split">
        <div class="campus-intro">
            <h1 id="mission-title">Sứ mạng và tầm nhìn</h1>
            <p>DUT đào tạo người làm kỹ thuật và công nghệ có khả năng vận dụng chuyên môn, phát triển ý tưởng mới và đóng góp cho cộng đồng.</p>
        </div>
        <figure class="campus-figure about-landscape">
            <img src="<c:out value='${innovationImage}' />" alt="Gian trưng bày của Khoa Cơ khí tại ngày hội khoa học công nghệ của DUT" width="850" height="588" fetchpriority="high">
            <figcaption>Gian trưng bày của Khoa Cơ khí tại ngày hội khoa học công nghệ và đổi mới sáng tạo, tháng 5 năm 2026</figcaption>
        </figure>
    </div>
    <div class="wrap">
        <div class="about-section campus-editorial-grid">
            <section aria-labelledby="mission-statement-title">
                <h2 id="mission-statement-title">Sứ mạng</h2>
                <p>Trường đào tạo nhân lực kỹ thuật và công nghệ có chuyên môn, năng lực đổi mới và khả năng khởi nghiệp. Hoạt động nghiên cứu, chuyển giao công nghệ hướng đến những nhu cầu thực tế của miền Trung và Tây Nguyên, đồng thời đóng góp cho phát triển bền vững trong nước và quốc tế.</p>
            </section>
            <section aria-labelledby="vision-title">
                <h2 id="vision-title">Tầm nhìn đến năm 2045</h2>
                <p>Trường hướng đến mô hình đại học nghiên cứu, đổi mới sáng tạo và tự chủ toàn diện, đóng vai trò trọng điểm ở miền Trung và cả nước. Mục tiêu dài hạn là xây dựng mô hình đại học thông minh và vươn vào nhóm các trường kỹ thuật, công nghệ hàng đầu châu Á.</p>
            </section>
        </div>
        <section class="about-section" aria-labelledby="education-philosophy-title">
            <h2 id="education-philosophy-title">Triết lý giáo dục</h2>
            <div class="about-grid about-grid-three">
                <section aria-labelledby="about-thinking-title">
                    <h3 id="about-thinking-title">Tư duy</h3>
                    <p>Tập đặt câu hỏi, tìm hiểu nguyên nhân và phân tích bằng chứng trước khi chọn cách giải quyết.</p>
                </section>
                <section aria-labelledby="about-creativity-title">
                    <h3 id="about-creativity-title">Sáng tạo</h3>
                    <p>Vận dụng kiến thức để phát triển giải pháp, thử nghiệm và điều chỉnh theo kết quả thực tế.</p>
                </section>
                <section aria-labelledby="about-kindness-title">
                    <h3 id="about-kindness-title">Nhân ái</h3>
                    <p>Quan tâm tới con người và cộng đồng khi học tập, nghiên cứu và đưa công nghệ vào sử dụng.</p>
                </section>
            </div>
        </section>
        <section class="about-section" aria-labelledby="core-values-title">
            <h2 id="core-values-title">Giá trị cốt lõi</h2>
            <dl class="about-grid about-values">
                <div>
                    <dt>Chất lượng và chuyên nghiệp</dt>
                    <dd>Làm việc có trách nhiệm, chú ý quy trình và kết quả trong học tập, giảng dạy và nghiên cứu.</dd>
                </div>
                <div>
                    <dt>Đổi mới và sáng tạo</dt>
                    <dd>Khuyến khích thử nghiệm ý tưởng và cải tiến cách giải quyết vấn đề.</dd>
                </div>
                <div>
                    <dt>Nhân văn và liêm chính</dt>
                    <dd>Tôn trọng người khác, giữ sự trung thực trong học tập và nghiên cứu khoa học.</dd>
                </div>
                <div>
                    <dt>Gắn kết và phục vụ cộng đồng</dt>
                    <dd>Hợp tác với các đơn vị và vận dụng chuyên môn để đáp ứng nhu cầu của xã hội.</dd>
                </div>
            </dl>
            <p class="about-source">Tham khảo Báo cáo thường niên 2025 và nội dung công bố về triết lý giáo dục của DUT.</p>
        </section>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
