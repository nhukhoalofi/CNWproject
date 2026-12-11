package model.dao;

import model.bean.CurriculumCourse;
import model.bean.CurriculumProgram;
import model.bean.CurriculumSemester;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public final class CurriculumDAO {
    public List<Integer> findCompleteCohorts(int majorId) throws SQLException {
        String sql = """
                SELECT DISTINCT p.cohort
                FROM curriculum_programs p
                WHERE p.major_id = ? AND p.semester_count > 0 AND p.semester_count = (
                    SELECT COUNT(DISTINCT c.semester) FROM curriculum_courses c
                    WHERE c.program_code = p.program_code AND c.semester BETWEEN 1 AND p.semester_count
                )
                ORDER BY p.cohort DESC
                """;
        List<Integer> cohorts = new ArrayList<>();
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setInt(1, majorId);
            try (var result = statement.executeQuery()) {
                while (result.next()) {
                    cohorts.add(result.getInt("cohort"));
                }
            }
        }
        return List.copyOf(cohorts);
    }

    public List<CurriculumProgram> findByMajorAndCohort(int majorId, int cohort) throws SQLException {
        String sql = """
                SELECT p.program_code, p.program_name, p.cohort, p.language, p.semester_count,
                       p.total_credits, p.required_credits, p.elective_credits, p.source_title,
                       c.position AS course_position, c.semester, c.course_code, c.course_name, c.credits, c.elective
                FROM curriculum_programs p
                LEFT JOIN curriculum_courses c ON c.program_code = p.program_code
                WHERE p.major_id = ? AND p.cohort = ?
                ORDER BY p.semester_count, p.program_code, CASE WHEN c.semester = 0 THEN 1 ELSE 0 END,
                         c.semester, c.position
                """;
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql)) {
            statement.setInt(1, majorId);
            statement.setInt(2, cohort);
            try (var result = statement.executeQuery()) {
                return readPrograms(result);
            }
        }
    }

    private static List<CurriculumProgram> readPrograms(ResultSet result) throws SQLException {
        List<CurriculumProgram> programs = new ArrayList<>();
        boolean hasRow = result.next();
        while (hasRow) {
            String code = result.getString("program_code");
            String name = result.getString("program_name");
            int cohort = result.getInt("cohort");
            String language = result.getString("language");
            int semesterCount = result.getInt("semester_count");
            var totalCredits = result.getBigDecimal("total_credits");
            var requiredCredits = result.getBigDecimal("required_credits");
            var electiveCredits = result.getBigDecimal("elective_credits");
            String sourceTitle = result.getString("source_title");
            Map<Integer, List<CurriculumCourse>> coursesBySemester = new LinkedHashMap<>();

            do {
                if (result.getObject("course_position") != null) {
                    int semester = result.getInt("semester");
                    coursesBySemester.computeIfAbsent(semester, ignored -> new ArrayList<>()).add(
                            new CurriculumCourse(result.getString("course_code"), result.getString("course_name"),
                                    result.getBigDecimal("credits"), result.getBoolean("elective")));
                }
                hasRow = result.next();
            } while (hasRow && code.equals(result.getString("program_code")));

            List<CurriculumSemester> semesters = coursesBySemester.entrySet().stream()
                    .map(entry -> new CurriculumSemester(entry.getKey(), entry.getValue())).toList();
            programs.add(new CurriculumProgram(code, name, cohort, language, semesterCount,
                    totalCredits, requiredCredits, electiveCredits, sourceTitle, semesters));
        }
        return List.copyOf(programs);
    }
}
