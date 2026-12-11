package model.bo;

import java.sql.SQLException;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.List;
import java.util.Set;
import java.util.regex.Pattern;
import model.bean.NewsArticle;
import model.bean.NewsEntry;
import model.bean.NewsInput;
import model.dao.NewsDAO;

public final class NewsBO {
    private static final ZoneId VIETNAM = ZoneId.of("Asia/Ho_Chi_Minh");
    private static final Pattern SLUG = Pattern.compile("[a-z0-9]+(?:-[a-z0-9]+)*");
    private static final Pattern IMAGE = Pattern.compile("/assets/images/(?:[a-z0-9-]+/)*[a-z0-9-]+\\.webp");
    private static final Set<String> FILTERS = Set.of("", "draft", "published", "hidden");
    private final NewsDAO news = new NewsDAO();

    public List<NewsArticle> articles(int limit) throws SQLException {
        return news.published(limit);
    }

    public NewsArticle article(String slug) throws SQLException, BusinessException {
        if (!validSlug(slug)) {
            throw notFound();
        }
        NewsArticle article = news.publishedBySlug(slug);
        if (article == null) {
            throw notFound();
        }
        return article;
    }

    public List<NewsEntry> search(String keyword, String status) throws SQLException, BusinessException {
        if (length(keyword) > 100 || !FILTERS.contains(status)) {
            throw new BusinessException(400, "Bộ lọc tin tức không hợp lệ.");
        }
        return news.search(keyword, status);
    }

    public NewsEntry entry(int id) throws SQLException, BusinessException {
        NewsEntry entry = news.find(id);
        if (entry == null) {
            throw notFound();
        }
        return entry;
    }

    public int create(String slug, NewsInput input, List<String> images) throws SQLException, BusinessException {
        if (!validSlug(slug)) {
            throw new BusinessException(400, "Mã đường dẫn tối đa 100 ký tự, dùng chữ thường không dấu, số và dấu gạch ngang giữa các từ.");
        }
        try {
            return news.create(slug, validate(input, images));
        } catch (SQLException ex) {
            if (ex.getErrorCode() == 1062) {
                throw new BusinessException(409, "Mã đường dẫn đã được sử dụng.");
            }
            throw ex;
        }
    }

    public void update(int id, int version, NewsInput input, List<String> images)
            throws SQLException, BusinessException {
        if (!news.update(id, version, validate(input, images))) {
            conflict(id);
        }
    }

    public void setPublished(int id, int version, boolean published) throws SQLException, BusinessException {
        LocalDate date = published ? LocalDate.now(VIETNAM) : null;
        if (!news.setPublished(id, version, published, date)) {
            conflict(id);
        }
    }

    public static boolean validImagePath(String image) {
        return image.length() <= 255 && IMAGE.matcher(image).matches();
    }

    private static NewsInput validate(NewsInput input, List<String> images) throws BusinessException {
        if (!images.contains(input.image())) {
            throw new BusinessException(400, "Vui lòng chọn ảnh WebP có sẵn trong dự án.");
        }
        return new NewsInput(required(input.title(), 200, "Tiêu đề"), required(input.category(), 80, "Chuyên mục"),
                required(input.summary(), 500, "Tóm tắt"), input.image(),
                required(input.imageAlt(), 200, "Mô tả ảnh"), required(input.source(), 200, "Nguồn tin"),
                required(input.body().replace("\r\n", "\n").replace('\r', '\n'), 12000, "Nội dung"));
    }

    private void conflict(int id) throws SQLException, BusinessException {
        entry(id);
        throw new BusinessException(409, "Bài viết đã thay đổi hoặc đang ở trạng thái này. Hãy mở lại bài viết rồi thử lại.");
    }

    private static boolean validSlug(String slug) {
        return slug != null && slug.length() <= 100 && SLUG.matcher(slug).matches();
    }

    private static String required(String value, int maxLength, String label) throws BusinessException {
        String text = value.strip();
        if (text.isEmpty() || length(text) > maxLength) {
            throw new BusinessException(400, label + " là trường bắt buộc và có tối đa " + maxLength + " ký tự.");
        }
        return text;
    }

    private static int length(String text) {
        return text.codePointCount(0, text.length());
    }

    private static BusinessException notFound() {
        return new BusinessException(404, "Không tìm thấy bài viết.");
    }
}
