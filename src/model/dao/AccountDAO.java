package model.dao;

import model.bean.Account;
import model.bean.Role;

import java.sql.SQLException;

public final class AccountDAO {
    public record Credentials(Account account, String passwordHash) {}

    public void insertUser(String fullName, String email, String passwordHash) throws SQLException {
        String sql = """
                INSERT INTO accounts (full_name, email, password_hash, account_role)
                VALUES (?, ?, ?, 'USER')
                """;
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setString(1, fullName);
            statement.setString(2, email);
            statement.setString(3, passwordHash);
            statement.executeUpdate();
        }
    }

    public Credentials findCredentials(String email) throws SQLException {
        String sql = """
                SELECT id, email, full_name, password_hash, account_role
                FROM accounts WHERE email = ?
                """;
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setString(1, email);
            try (var result = statement.executeQuery()) {
                if (!result.next()) {
                    return null;
                }
                Account account = new Account(result.getInt("id"), result.getString("email"),
                        result.getString("full_name"), Role.valueOf(result.getString("account_role")));
                return new Credentials(account, result.getString("password_hash"));
            }
        }
    }
}
