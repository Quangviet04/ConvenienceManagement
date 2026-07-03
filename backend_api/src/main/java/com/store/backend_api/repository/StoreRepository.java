package com.store.backend_api.repository;

import com.store.backend_api.entity.StoreEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface StoreRepository
        extends JpaRepository<StoreEntity, Integer> {
}