package com.store.backend_api.repository;

import com.store.backend_api.entity.StoreEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

public interface StoreRepository
        extends JpaRepository<StoreEntity, Integer> {
    @Query("""
SELECT COUNT(s)
FROM StoreEntity s
WHERE s.status =
com.store.backend_api.entity.enums.StoreStatus.Active
""")
    Long getTotalStores();
}