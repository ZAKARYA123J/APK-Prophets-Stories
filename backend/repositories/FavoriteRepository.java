package repositories;

import entities.Favorite;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface FavoriteRepository extends JpaRepository<Favorite, Long> {
    Page<Favorite> findByUserId(Long userId, Pageable pageable);
    Optional<Favorite> findByUserIdAndStoryId(Long userId, Long storyId);
    
    @Query("SELECT COUNT(f) FROM Favorite f WHERE f.story.id = :storyId")
    Long countByStoryId(@Param("storyId") Long storyId);
    
    @Query("SELECT CASE WHEN COUNT(f) > 0 THEN true ELSE false END FROM Favorite f WHERE f.userId = :userId AND f.story.id = :storyId")
    boolean existsByUserIdAndStoryId(@Param("userId") Long userId, @Param("storyId") Long storyId);
    
    void deleteByUserIdAndStoryId(Long userId, Long storyId);
}