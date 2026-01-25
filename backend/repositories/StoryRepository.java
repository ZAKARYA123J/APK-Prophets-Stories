package repositories;

import entities.Story;
import entities.Prophet;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface StoryRepository extends JpaRepository<Story, Long> {
    Page<Story> findByProphetId(Long prophetId, Pageable pageable);
    Page<Story> findByLanguage(String language, Pageable pageable);
    Page<Story> findByValidatedByExpertTrue(Pageable pageable);
    Page<Story> findByValidatedByExpertFalse(Pageable pageable);
    
    @Query("SELECT s FROM Story s JOIN s.prophet p WHERE p.id = :prophetId AND s.validatedByExpert = true")
    Page<Story> findValidatedStoriesByProphetId(@Param("prophetId") Long prophetId, Pageable pageable);
    
    @Query("SELECT s FROM Story s WHERE s.language = :language AND s.validatedByExpert = true")
    Page<Story> findValidatedStoriesByLanguage(@Param("language") String language, Pageable pageable);
}