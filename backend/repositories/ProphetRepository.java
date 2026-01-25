package repositories;

import entities.Prophet;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ProphetRepository extends JpaRepository<Prophet, Long> {
    Page<Prophet> findByIsValidatedTrue(Pageable pageable);
    Page<Prophet> findByIsValidatedFalse(Pageable pageable);
    Page<Prophet> findByName_arContainingIgnoreCaseOrName_frContainingIgnoreCaseOrName_enContainingIgnoreCase(
        String nameAr, String nameFr, String nameEn, Pageable pageable);
}