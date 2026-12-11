package model.bean;

import java.math.BigDecimal;

public record CurriculumCourse(String code, String name, BigDecimal credits, boolean elective) {
    public String getCode() { return code; }
    public String getName() { return name; }
    public BigDecimal getCredits() { return credits; }
    public boolean isElective() { return elective; }
}
