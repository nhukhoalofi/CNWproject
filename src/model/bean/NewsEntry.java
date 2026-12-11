package model.bean;

import java.time.LocalDate;
import java.util.Arrays;

public record NewsEntry(int id, String slug, NewsInput input, LocalDate publishedOn,
        boolean published, int version) {
    public int getId() { return id; }
    public String getSlug() { return slug; }
    public NewsInput getInput() { return input; }
    public boolean isPublished() { return published; }
    public int getVersion() { return version; }
    public String getStatusLabel() {
        if (published) {
            return "Đang công khai";
        }
        return publishedOn == null ? "Bản nháp" : "Đã ẩn";
    }

    public NewsArticle toArticle() {
        var paragraphs = Arrays.stream(input.body().split("\\R\\s*\\R"))
                .map(String::strip).filter(text -> !text.isEmpty()).toList();
        return new NewsArticle(slug, input.title(), publishedOn, input.category(), input.summary(),
                input.image(), input.imageAlt(), input.source(), paragraphs);
    }
}
