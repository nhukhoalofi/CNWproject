package model.dao;

import model.bean.Department;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public final class DepartmentDAO {
    public List<Department> list() throws SQLException {
        String sql = "SELECT id, name, description FROM departments ORDER BY name, id";
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql);
                var result = statement.executeQuery()) {
            List<Department> departments = new ArrayList<>();
            while (result.next()) {
                departments.add(new Department(result.getInt("id"), result.getString("name"),
                        result.getString("description")));
            }
            return departments;
        }
    }
}
