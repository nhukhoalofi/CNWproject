package model.bean;

import java.util.List;

public record CurriculumSemester(int number, List<CurriculumCourse> courses) {
    public CurriculumSemester {
        courses = List.copyOf(courses);
    }

    public int getNumber() { return number; }
    public List<CurriculumCourse> getCourses() { return courses; }
}
