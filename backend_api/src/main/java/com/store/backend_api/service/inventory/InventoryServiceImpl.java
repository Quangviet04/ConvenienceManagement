package com.store.backend_api.service.inventory;

import com.store.backend_api.dto.inventory.InventoryResponse;
import com.store.backend_api.entity.StoreInventoryEntity;
import com.store.backend_api.repository.StoreInventoryRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class InventoryServiceImpl
        implements InventoryService {

    private final StoreInventoryRepository
            storeInventoryRepository;

    @Override
    public List<InventoryResponse>
    getInventory(Integer storeId) {

        List<StoreInventoryEntity> inventories =
                storeInventoryRepository
                        .findByStoreStoreId(storeId);

        return inventories.stream()
                .map(this::toResponse)
                .toList();
    }

    private InventoryResponse
    toResponse(StoreInventoryEntity inventory) {

        return InventoryResponse.builder()
                .productId(
                        inventory.getProduct()
                                .getProductId()
                )
                .productName(
                        inventory.getProduct()
                                .getProductName()
                )
                .barcode(
                        inventory.getProduct()
                                .getBarcode()
                )
                .quantity(
                        inventory.getQuantity()
                )
                .build();
    }
}