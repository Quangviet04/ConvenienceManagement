package com.store.backend_api.service.manager;

import com.store.backend_api.dto.manager.ManagerInventoryResponse;
import com.store.backend_api.dto.manager.ManagerStoreResponse;
import com.store.backend_api.dto.manager.UpdateInventoryRequest;
import com.store.backend_api.entity.StoreInventoryEntity;
import com.store.backend_api.repository.StoreInventoryRepository;
import com.store.backend_api.repository.StoreRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ManagerInventoryServiceImpl
        implements ManagerInventoryService {

    private final StoreInventoryRepository storeInventoryRepository;
    private final StoreRepository storeRepository;

    @Override
    public List<ManagerInventoryResponse> getAllInventories() {

        return storeInventoryRepository.findAll()
                .stream()
                .map(this::mapToResponse)
                .toList();
    }

    private ManagerInventoryResponse mapToResponse(
            StoreInventoryEntity inventory
    ) {

        String status;

        if (inventory.getQuantity() == 0) {
            status = "OUT OF STOCK";
        } else if (
                inventory.getQuantity()
                        <= inventory.getMinimumThreshold()
        ) {
            status = "LOW STOCK";
        } else {
            status = "NORMAL";
        }

        return ManagerInventoryResponse.builder()
                .storeId(inventory.getStore().getStoreId())
                .storeName(inventory.getStore().getStoreName())
                .productId(inventory.getProduct().getProductId())
                .productName(inventory.getProduct().getProductName())
                .quantity(inventory.getQuantity())
                .minimumThreshold(inventory.getMinimumThreshold())
                .inventoryStatus(status)
                .build();
    }
    @Override
    public List<ManagerInventoryResponse> searchInventories(
            String keyword
    ) {

        return storeInventoryRepository
                .findByProductProductNameContainingIgnoreCase(keyword)
                .stream()
                .map(this::mapToResponse)
                .toList();
    }
    @Override
    public List<ManagerInventoryResponse> filterByStore(Integer storeId) {

        return storeInventoryRepository
                .findByStoreStoreId(storeId)
                .stream()
                .map(this::mapToResponse)
                .toList();
    }
    @Override
    public List<ManagerInventoryResponse> lowStockInventories() {

        return storeInventoryRepository
                .findAll()
                .stream()
                .filter(i ->
                        i.getQuantity()
                                <= i.getMinimumThreshold()
                )
                .map(this::mapToResponse)
                .toList();
    }
    @Override
    public ManagerInventoryResponse updateInventory(
            Integer storeId,
            Long productId,
            UpdateInventoryRequest request
    ) {

        StoreInventoryEntity inventory =
                storeInventoryRepository
                        .findByStoreStoreIdAndProductProductId(
                                storeId,
                                productId
                        )
                        .orElseThrow(() ->
                                new RuntimeException("Inventory not found"));

        inventory.setQuantity(request.getQuantity());

        inventory.setMinimumThreshold(
                request.getMinimumThreshold()
        );

        inventory = storeInventoryRepository.save(inventory);

        return mapToResponse(inventory);
    }
    @Override
    public List<ManagerStoreResponse> getAllStores() {

        return storeRepository.findAll()
                .stream()
                .map(store -> ManagerStoreResponse.builder()
                        .storeId(store.getStoreId())
                        .storeName(store.getStoreName())
                        .build())
                .toList();
    }
}