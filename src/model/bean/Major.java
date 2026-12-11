package model.bean;

public record Major(
        int id, String code, String name, Department department, String summary,
        String curriculum, String knowledge, String career, boolean featured) {
    public int getId() { return id; }
    public String getCode() { return code; }
    public String getName() { return name; }
    public Department getDepartment() { return department; }
    public String getSummary() { return summary; }
    public String getCurriculum() { return curriculum; }
    public String getKnowledge() { return knowledge; }
    public String getCareer() { return career; }
    public boolean isFeatured() { return featured; }
}
