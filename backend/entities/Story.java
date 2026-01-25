package entities;

import com.fasterxml.jackson.annotation.JsonIgnore;
import javax.persistence.*;
import java.time.LocalDateTime;
import java.util.List;

@Entity
@Table(name = "stories")
public class Story {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String title;

    @Lob
    private String content;

    @Column(nullable = false)
    private String language; // AR / FR / EN

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prophet_id", nullable = false)
    @JsonIgnore
    private Prophet prophet;

    @Column(name = "validated_by_expert")
    private Boolean validatedByExpert = false;

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @OneToMany(mappedBy = "story", fetch = FetchType.LAZY, cascade = CascadeType.ALL, orphanRemoval = true)
    @JsonIgnore
    private List<QuranVerse> verses;

    @OneToMany(mappedBy = "story", fetch = FetchType.LAZY, cascade = CascadeType.ALL, orphanRemoval = true)
    @JsonIgnore
    private List<Favorite> favorites;

    // Constructors
    public Story() {
        this.createdAt = LocalDateTime.now();
    }

    public Story(String title, String content, String language, Prophet prophet) {
        this();
        this.title = title;
        this.content = content;
        this.language = language;
        this.prophet = prophet;
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getLanguage() {
        return language;
    }

    public void setLanguage(String language) {
        this.language = language;
    }

    public Prophet getProphet() {
        return prophet;
    }

    public void setProphet(Prophet prophet) {
        this.prophet = prophet;
    }

    public Boolean getValidatedByExpert() {
        return validatedByExpert;
    }

    public void setValidatedByExpert(Boolean validatedByExpert) {
        this.validatedByExpert = validatedByExpert;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public List<QuranVerse> getVerses() {
        return verses;
    }

    public void setVerses(List<QuranVerse> verses) {
        this.verses = verses;
    }

    public List<Favorite> getFavorites() {
        return favorites;
    }

    public void setFavorites(List<Favorite> favorites) {
        this.favorites = favorites;
    }
}