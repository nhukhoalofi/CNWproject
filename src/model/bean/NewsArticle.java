package model.bean;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

public record NewsArticle(String slug, String title, LocalDate publishedOn, String category,
        String summary, String image, String imageAlt, String source, List<String> paragraphs) {
    private static final DateTimeFormatter DISPLAY_DATE = DateTimeFormatter.ofPattern("dd/MM/uuuu");

    public NewsArticle {
        paragraphs = List.copyOf(paragraphs);
    }

    public String getSlug() { return slug; }
    public String getTitle() { return title; }
    public String getDate() { return publishedOn.toString(); }
    public String getDisplayDate() { return publishedOn.format(DISPLAY_DATE); }
    public String getCategory() { return category; }
    public String getSummary() { return summary; }
    public String getImage() { return image; }
    public String getImageAlt() { return imageAlt; }
    public String getSource() { return source; }
    public List<String> getParagraphs() { return paragraphs; }
}
