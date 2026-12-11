package model.bean;

import java.math.BigDecimal;
import java.util.List;

public record CurriculumProgram(String code, String name, int cohort, String language, int semesterCount,
        BigDecimal totalCredits, BigDecimal requiredCredits, BigDecimal electiveCredits, String sourceTitle,
        List<CurriculumSemester> semesters) {
    public CurriculumProgram {
        semesters = List.copyOf(semesters);
    }

    public String getCode() { return code; }
    public String getName() { return name; }
    public int getCohort() { return cohort; }
    public String getLanguage() { return language; }
    public int getSemesterCount() { return semesterCount; }
    public BigDecimal getTotalCredits() { return totalCredits; }
    public BigDecimal getRequiredCredits() { return requiredCredits; }
    public BigDecimal getElectiveCredits() { return electiveCredits; }
    public String getSourceTitle() { return sourceTitle; }
    public List<CurriculumSemester> getSemesters() { return semesters; }

    public boolean isPublicCode() {
        return !code.isEmpty() && code.chars().allMatch(Character::isDigit);
    }

    public boolean isPartial() {
        return semesters.stream().filter(semester -> semester.number() > 0 && semester.number() <= semesterCount)
                .count() < semesterCount;
    }
}
