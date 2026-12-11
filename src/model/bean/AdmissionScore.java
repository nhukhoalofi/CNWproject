package model.bean;

import java.math.BigDecimal;

public record AdmissionScore(int year, String method, BigDecimal score, String note) {
    public int getYear() { return year; }
    public String getMethod() { return method; }
    public BigDecimal getScore() { return score; }
    public String getNote() { return note; }
}
