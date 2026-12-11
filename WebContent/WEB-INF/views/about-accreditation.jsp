<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Kiểm định chất lượng" />
<c:set var="activePage" value="about" />
<%@ include file="fragments/header.jspf" %>
<div class="campus-page campus-about">
    <div class="wrap campus-mast">
        <div class="campus-intro">
            <h1 id="achievement-title">Kiểm định chất lượng</h1>
            <p>DUT được Hcéres đánh giá ở cấp cơ sở giáo dục. Ở cấp chương trình đào tạo, từng chương trình được đánh giá theo bộ tiêu chuẩn của tổ chức kiểm định và có thời hạn công nhận riêng.</p>
        </div>
    </div>
    <div class="wrap">
        <section class="about-section" aria-labelledby="accreditation-milestones-title">
            <h2 id="accreditation-milestones-title">Các mốc chứng nhận HCERES</h2>
            <p>Hội đồng cấp cao về đánh giá nghiên cứu và giáo dục đại học của Pháp (Hcéres) xem xét cách trường quản trị, tổ chức nghiên cứu và đổi mới sáng tạo, xây dựng chính sách đào tạo và hỗ trợ người học.</p>
            <dl class="campus-timeline about-timeline">
                <div>
                    <dt><time datetime="2017">2017</time></dt>
                    <dd>Trường được công nhận ở chu kỳ kiểm định cấp cơ sở giáo dục đầu tiên.</dd>
                </div>
                <div>
                    <dt><time datetime="2023">2023</time></dt>
                    <dd>Cuối năm, đoàn đánh giá ngoài khảo sát và làm việc tại DUT để chuẩn bị cho chu kỳ tiếp theo.</dd>
                </div>
                <div>
                    <dt><time datetime="2024-04-10">04/2024</time></dt>
                    <dd>Hcéres công nhận DUT đạt chuẩn chu kỳ 2. Chứng nhận có hiệu lực từ ngày 10/4/2024.</dd>
                </div>
                <div>
                    <dt><time datetime="2029-04">04/2029</time></dt>
                    <dd>Thời hạn công nhận của chu kỳ 2 kết thúc ngày 10/4/2029.</dd>
                </div>
            </dl>
        </section>
        <section class="about-section" aria-labelledby="accreditation-programs-title">
            <h2 id="accreditation-programs-title">Kiểm định chương trình đào tạo</h2>
            <p>Trong báo cáo tại tọa đàm ngày 31/7/2026, DUT công bố 33 chương trình đại học và thạc sĩ đã được kiểm định theo các chuẩn quốc tế. Các ví dụ dưới đây lấy theo bảng kết quả công bố của trường.</p>
            <dl class="about-program-list">
                <div>
                    <dt>AUN-QA</dt>
                    <dd>Kỹ thuật nhiệt và Kỹ thuật môi trường được đánh giá theo tiêu chuẩn của Mạng lưới đảm bảo chất lượng các trường đại học ASEAN. Hai chứng nhận có thời hạn đến 14/7/2028.</dd>
                </div>
                <div>
                    <dt>ASIIN</dt>
                    <dd>Công nghệ thông tin và Công nghệ thông tin (Tiếng Nhật) được tổ chức ASIIN của Đức kiểm định, với thời hạn công nhận đến 30/9/2029.</dd>
                </div>
                <div>
                    <dt>CTI và ENAEE</dt>
                    <dd>Ba chương trình kỹ sư Việt–Pháp (PFIEV) về sản xuất tự động, tin học công nghiệp và công nghệ phần mềm có kết quả công nhận đến 31/8/2028 theo bảng kết quả của DUT.</dd>
                </div>
            </dl>
            <a class="campus-link" href="<c:out value='${majorsUrl}' />">Tra cứu ngành và khung chương trình đào tạo</a>
            <p class="about-source">Tham khảo quyết định công nhận của Hcéres, kết quả kiểm định do DUT công bố và thông tin tại tọa đàm ngày 31/7/2026.</p>
        </section>
    </div>
</div>
<%@ include file="fragments/footer.jspf" %>
