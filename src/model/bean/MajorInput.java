package model.bean;

public record MajorInput(
        String code, String name, int departmentId, String summary,
        String curriculum, String knowledge, String career, boolean featured) {
    public String getCode() { return code; }
    public String getName() { return name; }
    public int getDepartmentId() { return departmentId; }
    public String getSummary() { return summary; }
    public String getCurriculum() { return curriculum; }
    public String getKnowledge() { return knowledge; }
    public String getCareer() { return career; }
    public boolean isFeatured() { return featured; }
}
