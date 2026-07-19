package com.store.backend_api.service.manager;

import com.store.backend_api.dto.manager.ManagerInventoryResponse;
import com.store.backend_api.dto.manager.ManagerStoreResponse;
import com.store.backend_api.dto.manager.UpdateInventoryRequest;

import java.util.List;

public interface ManagerInventoryService {

    List<ManagerInventoryResponse> getAllInventories();
    List<ManagerInventoryResponse> searchInventories(String keyword);
    List<ManagerInventoryResponse> filterByStore(Integer storeId);
    List<ManagerInventoryResponse> lowStockInventories();
    ManagerInventoryResponse updateInventory(
            Integer storeId,
            Long productId,
            UpdateInventoryRequest request
    );
    List<ManagerStoreResponse> getAllStores();
}