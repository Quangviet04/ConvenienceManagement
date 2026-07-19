package com.store.backend_api.repository;

import com.store.backend_api.entity.ProductEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface ProductRepository
        extends JpaRepository<ProductEntity, Long> {

    List<ProductEntity> findByProductNameContainingIgnoreCase(String keyword);
    List<ProductEntity> findByIsActive(Boolean isActive);
    List<ProductEntity> findByCategory_CategoryId(Long categoryId);
    @Query("""
SELECT COUNT(p)
FROM ProductEntity p
WHERE p.isActive = true
""")
    Long getTotalProducts();
}