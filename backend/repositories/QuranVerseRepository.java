package repositories;

import entities.QuranVerse;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface QuranVerseRepository extends JpaRepository<QuranVerse, Long> {
    Page<QuranVerse> findByStoryId(Long storyId, Pageable pageable);
    Page<QuranVerse> findByProphetId(Long prophetId, Pageable pageable);
    Page<QuranVerse> findByLanguage(String language, Pageable pageable);
    Page<QuranVerse> findBySurahNumber(Integer surahNumber, Pageable pageable);
    
    @Query("SELECT qv FROM QuranVerse qv WHERE qv.surahNumber = :surahNumber AND qv.ayahNumber = :ayahNumber")
    List<QuranVerse> findBySurahAndAyahNumber(@Param("surahNumber") Integer surahNumber, 
                                              @Param("ayahNumber") Integer ayahNumber);
    
    @Query("SELECT qv FROM QuranVerse qv WHERE qv.story.id = :storyId AND qv.language = :language")
    Page<QuranVerse> findByStoryIdAndLanguage(@Param("storyId") Long storyId, 
                                              @Param("language") String language, Pageable pageable);
    
    @Query("SELECT qv FROM QuranVerse qv WHERE qv.prophet.id = :prophetId AND qv.language = :language")
    Page<QuranVerse> findByProphetIdAndLanguage(@Param("prophetId") Long prophetId, 
                                                @Param("language") String language, Pageable pageable);
}