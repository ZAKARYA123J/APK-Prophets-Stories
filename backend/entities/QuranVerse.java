package entities;

import com.fasterxml.jackson.annotation.JsonIgnore;
import javax.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "quran_verses")
public class QuranVerse {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "surah_number", nullable = false)
    private Integer surahNumber;

    @Column(name = "ayah_number", nullable = false)
    private Integer ayahNumber;

    @Column(name = "text_ar", nullable = false, columnDefinition = "TEXT")
    private String textAr;

    @Column(name = "text_translation", nullable = false, columnDefinition = "TEXT")
    private String textTranslation;

    @Column(nullable = false)
    private String language; // AR / FR / EN

    @Column(name = "audio_url")
    private String audioUrl;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "story_id", nullable = false)
    @JsonIgnore
    private Story story;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "prophet_id", nullable = false)
    @JsonIgnore
    private Prophet prophet;

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    // Constructors
    public QuranVerse() {
        this.createdAt = LocalDateTime.now();
    }

    public QuranVerse(Integer surahNumber, Integer ayahNumber, String textAr, String textTranslation, 
                     String language, Story story, Prophet prophet) {
        this();
        this.surahNumber = surahNumber;
        this.ayahNumber = ayahNumber;
        this.textAr = textAr;
        this.textTranslation = textTranslation;
        this.language = language;
        this.story = story;
        this.prophet = prophet;
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Integer getSurahNumber() {
        return surahNumber;
    }

    public void setSurahNumber(Integer surahNumber) {
        this.surahNumber = surahNumber;
    }

    public Integer getAyahNumber() {
        return ayahNumber;
    }

    public void setAyahNumber(Integer ayahNumber) {
        this.ayahNumber = ayahNumber;
    }

    public String getTextAr() {
        return textAr;
    }

    public void setTextAr(String textAr) {
        this.textAr = textAr;
    }

    public String getTextTranslation() {
        return textTranslation;
    }

    public void setTextTranslation(String textTranslation) {
        this.textTranslation = textTranslation;
    }

    public String getLanguage() {
        return language;
    }

    public void setLanguage(String language) {
        this.language = language;
    }

    public String getAudioUrl() {
        return audioUrl;
    }

    public void setAudioUrl(String audioUrl) {
        this.audioUrl = audioUrl;
    }

    public Story getStory() {
        return story;
    }

    public void setStory(Story story) {
        this.story = story;
    }

    public Prophet getProphet() {
        return prophet;
    }

    public void setProphet(Prophet prophet) {
        this.prophet = prophet;
    }

    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
}