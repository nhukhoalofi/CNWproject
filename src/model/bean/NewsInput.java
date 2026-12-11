package model.bean;

public record NewsInput(String title, String category, String summary, String image,
        String imageAlt, String source, String body) {
    public String getTitle() { return title; }
    public String getCategory() { return category; }
    public String getSummary() { return summary; }
    public String getImage() { return image; }
    public String getImageAlt() { return imageAlt; }
    public String getSource() { return source; }
    public String getBody() { return body; }
}
