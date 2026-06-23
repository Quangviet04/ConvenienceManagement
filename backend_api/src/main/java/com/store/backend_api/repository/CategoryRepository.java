package com.store.backend_api.repository;

import com.store.backend_api.entity.CategoryEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CategoryRepository
        extends JpaRepository<CategoryEntity, Long> {
}