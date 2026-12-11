package model.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

final class Database {
    private Database() {}

    static Connection open() throws SQLException {
        String url = setting("dut.db.url", "DUT_DB_URL", "jdbc:mysql://localhost:3306/dut_portal");
        String driver;

        if (url.startsWith("jdbc:mysql:")) {
            driver = "com.mysql.cj.jdbc.Driver";
        } else if (url.startsWith("jdbc:mariadb:")) {
            driver = "org.mariadb.jdbc.Driver";
        } else {
            throw new SQLException("URL JDBC phải dùng tiền tố jdbc:mysql: hoặc jdbc:mariadb:.");
        }

        try {
            Class.forName(driver);
        } catch (ClassNotFoundException ex) {
            throw new SQLException("Thiếu trình điều khiển JDBC: " + driver, ex);
        }

        return DriverManager.getConnection(url,
                setting("dut.db.user", "DUT_DB_USER", "root"),
                setting("dut.db.password", "DUT_DB_PASSWORD", ""));
    }

    private static String setting(String property, String environment, String fallback) {
        String value = System.getProperty(property);
        if (value == null) {
            value = System.getenv(environment);
        }
        return value == null ? fallback : value;
    }
}
