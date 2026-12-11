package model.dao;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import model.bean.NewsArticle;
import model.bean.NewsEntry;
import model.bean.NewsInput;

public final class NewsDAO {
    private static final String COLUMNS = """
            SELECT id, slug, title, category, summary, image, image_alt, source_title, body,
                   published_on, is_published, version
            FROM news_articles
            """;

    public List<NewsArticle> published(int limit) throws SQLException {
        String sql = COLUMNS + "WHERE is_published = TRUE ORDER BY published_on DESC, id DESC LIMIT ?";
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setInt(1, limit);
            try (var rows = statement.executeQuery()) {
                List<NewsArticle> news = new ArrayList<>();
                while (rows.next()) {
                    news.add(read(rows).toArticle());
                }
                return news;
            }
        }
    }

    public NewsArticle publishedBySlug(String slug) throws SQLException {
        String sql = COLUMNS + "WHERE slug = ? AND is_published = TRUE";
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setString(1, slug);
            try (var rows = statement.executeQuery()) {
                return rows.next() ? read(rows).toArticle() : null;
            }
        }
    }

    public List<NewsEntry> search(String keyword, String status) throws SQLException {
        String statusFilter = switch (status) {
            case "published" -> " AND is_published = TRUE";
            case "draft" -> " AND is_published = FALSE AND published_on IS NULL";
            case "hidden" -> " AND is_published = FALSE AND published_on IS NOT NULL";
            default -> "";
        };
        String sql = COLUMNS + """
                WHERE (LOCATE(?, title) > 0 OR LOCATE(?, CONVERT(slug USING utf8mb4) COLLATE utf8mb4_unicode_ci) > 0)
                """ + statusFilter + " ORDER BY id DESC";
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setString(1, keyword);
            statement.setString(2, keyword);
            try (var rows = statement.executeQuery()) {
                List<NewsEntry> news = new ArrayList<>();
                while (rows.next()) {
                    news.add(read(rows));
                }
                return news;
            }
        }
    }

    public NewsEntry find(int id) throws SQLException {
        try (var connection = Database.open(); var statement = connection.prepareStatement(COLUMNS + "WHERE id = ?")) {
            statement.setInt(1, id);
            try (var rows = statement.executeQuery()) {
                return rows.next() ? read(rows) : null;
            }
        }
    }

    public int create(String slug, NewsInput input) throws SQLException {
        String sql = """
                INSERT INTO news_articles (title, category, summary, image, image_alt, source_title, body, slug)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """;
        try (var connection = Database.open();
                var statement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            bindInput(statement, input);
            statement.setString(8, slug);
            statement.executeUpdate();
            try (var keys = statement.getGeneratedKeys()) {
                if (!keys.next()) {
                    throw new SQLException("Không lấy được mã bài viết vừa tạo.");
                }
                return keys.getInt(1);
            }
        }
    }

    public boolean update(int id, int version, NewsInput input) throws SQLException {
        String sql = """
                UPDATE news_articles
                SET title = ?, category = ?, summary = ?, image = ?, image_alt = ?, source_title = ?, body = ?,
                    version = version + 1
                WHERE id = ? AND version = ?
                """;
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            bindInput(statement, input);
            statement.setInt(8, id);
            statement.setInt(9, version);
            return statement.executeUpdate() == 1;
        }
    }

    public boolean setPublished(int id, int version, boolean published, LocalDate date) throws SQLException {
        String sql = """
                UPDATE news_articles
                SET is_published = ?, published_on = COALESCE(published_on, ?), version = version + 1
                WHERE id = ? AND version = ? AND is_published = ?
                """;
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setBoolean(1, published);
            statement.setObject(2, date);
            statement.setInt(3, id);
            statement.setInt(4, version);
            statement.setBoolean(5, !published);
            return statement.executeUpdate() == 1;
        }
    }

    private static void bindInput(PreparedStatement statement, NewsInput input) throws SQLException {
        statement.setString(1, input.title());
        statement.setString(2, input.category());
        statement.setString(3, input.summary());
        statement.setString(4, input.image());
        statement.setString(5, input.imageAlt());
        statement.setString(6, input.source());
        statement.setString(7, input.body());
    }

    private static NewsEntry read(ResultSet rows) throws SQLException {
        var input = new NewsInput(rows.getString("title"), rows.getString("category"), rows.getString("summary"),
                rows.getString("image"), rows.getString("image_alt"), rows.getString("source_title"),
                rows.getString("body"));
        return new NewsEntry(rows.getInt("id"), rows.getString("slug"), input,
                rows.getObject("published_on", LocalDate.class), rows.getBoolean("is_published"),
                rows.getInt("version"));
    }
}
