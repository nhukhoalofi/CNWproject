package model.dao;

import model.bean.Department;
import model.bean.Major;
import model.bean.MajorInput;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

public final class MajorDAO {
    private static final String SELECT = """
            SELECT m.id, m.code, m.name, m.summary, m.curriculum, m.knowledge, m.career, m.featured,
                   d.id AS department_id, d.name AS department_name, d.description AS department_description
            FROM majors m JOIN departments d ON d.id = m.department_id
            """;

    public List<Major> search(String keyword, Integer departmentId) throws SQLException {
        StringBuilder sql = new StringBuilder(SELECT);
        sql.append(" WHERE 1 = 1");
        if (!keyword.isEmpty()) {
            sql.append(" AND (REPLACE(LOWER(m.name), 'đ', 'd') LIKE ? ESCAPE '!'"
                    + " OR m.code LIKE ? ESCAPE '!')");
        }
        if (departmentId != null) {
            sql.append(" AND m.department_id = ?");
        }
        sql.append(" ORDER BY m.name, m.id");

        try (var connection = Database.open(); var statement = connection.prepareStatement(sql.toString())) {
            int parameter = 1;
            if (!keyword.isEmpty()) {
                String pattern = likePattern(keyword);
                statement.setString(parameter++, pattern);
                statement.setString(parameter++, pattern);
            }
            if (departmentId != null) {
                statement.setInt(parameter, departmentId);
            }
            try (var result = statement.executeQuery()) {
                return readMajors(result);
            }
        }
    }

    public List<Major> featured() throws SQLException {
        String sql = SELECT + " WHERE m.featured = 1 ORDER BY m.name, m.id";
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql);
                var result = statement.executeQuery()) {
            return readMajors(result);
        }
    }

    public Major find(int majorId) throws SQLException {
        String sql = SELECT + " WHERE m.id = ?";
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setInt(1, majorId);
            try (var result = statement.executeQuery()) {
                return result.next() ? readMajor(result) : null;
            }
        }
    }

    public List<Major> findSaved(int accountId) throws SQLException {
        String sql = SELECT + """
                 JOIN saved_majors s ON s.major_id = m.id
                 WHERE s.account_id = ? ORDER BY s.saved_at DESC, m.id DESC
                """;
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setInt(1, accountId);
            try (var result = statement.executeQuery()) {
                return readMajors(result);
            }
        }
    }

    public int insert(MajorInput major) throws SQLException {
        String sql = """
                INSERT INTO majors (code, name, department_id, summary, curriculum, knowledge, career, featured)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """;
        try (var connection = Database.open();
                var statement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            bindMajor(statement, major);
            statement.executeUpdate();
            try (var result = statement.getGeneratedKeys()) {
                if (!result.next()) {
                    throw new SQLException("Không thể đọc mã định danh của ngành vừa thêm.");
                }
                return result.getInt(1);
            }
        }
    }

    public boolean update(int majorId, MajorInput major) throws SQLException {
        String sql = """
                UPDATE majors SET code = ?, name = ?, department_id = ?, summary = ?, curriculum = ?,
                                  knowledge = ?, career = ?, featured = ?
                WHERE id = ?
                """;
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            bindMajor(statement, major);
            statement.setInt(9, majorId);
            if (statement.executeUpdate() > 0) {
                return true;
            }
            // Một số cấu hình JDBC trả về 0 khi dữ liệu gửi lên giữ nguyên.
            try (var exists = connection.prepareStatement("SELECT 1 FROM majors WHERE id = ?")) {
                exists.setInt(1, majorId);
                try (var result = exists.executeQuery()) {
                    return result.next();
                }
            }
        }
    }

    public boolean delete(int majorId) throws SQLException {
        try (var connection = Database.open(); var statement =
                connection.prepareStatement("DELETE FROM majors WHERE id = ?")) {
            statement.setInt(1, majorId);
            return statement.executeUpdate() > 0;
        }
    }

    private static String likePattern(String keyword) {
        String literal = keyword.toLowerCase(Locale.ROOT).replace('đ', 'd');
        return "%" + literal.replace("!", "!!").replace("%", "!%").replace("_", "!_") + "%";
    }

    private static List<Major> readMajors(ResultSet result) throws SQLException {
        List<Major> majors = new ArrayList<>();
        while (result.next()) {
            majors.add(readMajor(result));
        }
        return majors;
    }

    private static Major readMajor(ResultSet result) throws SQLException {
        Department department = new Department(result.getInt("department_id"),
                result.getString("department_name"), result.getString("department_description"));
        return new Major(result.getInt("id"), result.getString("code"), result.getString("name"),
                department, result.getString("summary"), result.getString("curriculum"),
                result.getString("knowledge"), result.getString("career"), result.getBoolean("featured"));
    }

    private static void bindMajor(PreparedStatement statement, MajorInput major) throws SQLException {
        statement.setString(1, major.code());
        statement.setString(2, major.name());
        statement.setInt(3, major.departmentId());
        statement.setString(4, major.summary());
        statement.setString(5, major.curriculum());
        statement.setString(6, major.knowledge());
        statement.setString(7, major.career());
        statement.setBoolean(8, major.featured());
    }
}
