package model.dao;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import model.bean.AdmissionScore;

public final class AdmissionScoreDAO {
    public Map<Integer, List<AdmissionScore>> findLatest() throws SQLException {
        String sql = """
                SELECT scores.major_id, scores.admission_year, scores.method, scores.score, scores.note
                FROM admission_scores scores
                JOIN (SELECT major_id, MAX(admission_year) AS admission_year
                      FROM admission_scores GROUP BY major_id) latest
                USING (major_id, admission_year)
                ORDER BY scores.major_id, CASE WHEN scores.method = 'Xét điểm thi THPT' THEN 0 ELSE 1 END,
                         scores.method
                """;
        Map<Integer, List<AdmissionScore>> scores = new HashMap<>();
        try (var connection = Database.open(); var statement = connection.prepareStatement(sql);
                var result = statement.executeQuery()) {
            while (result.next()) {
                var score = new AdmissionScore(result.getInt("admission_year"), result.getString("method"),
                        result.getBigDecimal("score"), result.getString("note"));
                scores.computeIfAbsent(result.getInt("major_id"), id -> new ArrayList<>()).add(score);
            }
        }
        scores.replaceAll((id, entries) -> List.copyOf(entries));
        return Map.copyOf(scores);
    }
}
