package com.store.backend_api.repository;

import com.store.backend_api.entity.ProductEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ProductRepository
        extends JpaRepository<ProductEntity, Long> {

    List<ProductEntity> findByProductNameContainingIgnoreCase(String keyword);
    List<ProductEntity> findByIsActive(Boolean isActive);
    List<ProductEntity> findByCategory_CategoryId(Long categoryId);
}