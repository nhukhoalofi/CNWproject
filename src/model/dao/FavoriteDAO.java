package model.dao;

import java.sql.SQLException;

public final class FavoriteDAO {
    public boolean contains(int accountId, int majorId) throws SQLException {
        String sql = "SELECT 1 FROM saved_majors WHERE account_id = ? AND major_id = ?";
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setInt(1, accountId);
            statement.setInt(2, majorId);
            try (var result = statement.executeQuery()) {
                return result.next();
            }
        }
    }

    public void save(int accountId, int majorId) throws SQLException {
        String sql = """
                INSERT INTO saved_majors (account_id, major_id) VALUES (?, ?)
                ON DUPLICATE KEY UPDATE saved_at = saved_at
                """;
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setInt(1, accountId);
            statement.setInt(2, majorId);
            statement.executeUpdate();
        }
    }

    public void remove(int accountId, int majorId) throws SQLException {
        String sql = "DELETE FROM saved_majors WHERE account_id = ? AND major_id = ?";
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setInt(1, accountId);
            statement.setInt(2, majorId);
            statement.executeUpdate();
        }
    }
}
