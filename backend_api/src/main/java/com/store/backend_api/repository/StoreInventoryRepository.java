package com.store.backend_api.repository;

import com.store.backend_api.entity.StoreInventoryEntity;
import com.store.backend_api.entity.StoreInventoryId;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface StoreInventoryRepository
        extends JpaRepository<
        StoreInventoryEntity,
        StoreInventoryId
        > {

    List<StoreInventoryEntity>
    findByStoreStoreId(Integer storeId);

    Optional<StoreInventoryEntity>
    findByStoreStoreIdAndProductProductId(
            Integer storeId,
            Long productId
    );
    List<StoreInventoryEntity>
    findByProductProductNameContainingIgnoreCase(String keyword);
    List<StoreInventoryEntity>
    findByQuantityLessThanEqual(Integer quantity);
}