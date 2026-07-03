package com.store.backend_api.service.inventory;

import com.store.backend_api.dto.inventory.InventoryResponse;

import java.util.List;

public interface InventoryService {

    List<InventoryResponse>
    getInventory(Integer storeId);

}