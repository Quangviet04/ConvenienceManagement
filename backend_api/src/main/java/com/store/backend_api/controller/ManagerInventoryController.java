package com.store.backend_api.controller;

import com.store.backend_api.dto.manager.ManagerInventoryResponse;
import com.store.backend_api.dto.manager.ManagerStoreResponse;
import com.store.backend_api.dto.manager.UpdateInventoryRequest;
import com.store.backend_api.service.manager.ManagerInventoryService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/manager/inventories")
@RequiredArgsConstructor
public class ManagerInventoryController {

    private final ManagerInventoryService managerInventoryService;

    @GetMapping
    public List<ManagerInventoryResponse> getInventories() {

        return managerInventoryService.getAllInventories();

    }
    @GetMapping("/search")
    public List<ManagerInventoryResponse> searchInventory(
            @RequestParam String keyword
    ) {
        return managerInventoryService.searchInventories(keyword);
    }
    @GetMapping("/store")
    public List<ManagerInventoryResponse> filterByStore(
            @RequestParam Integer storeId
    ) {
        return managerInventoryService.filterByStore(storeId);
    }
    @GetMapping("/low-stock")
    public List<ManagerInventoryResponse> lowStock() {

        return managerInventoryService
                .lowStockInventories();
    }
    @PutMapping
    public ManagerInventoryResponse updateInventory(

            @RequestParam Integer storeId,

            @RequestParam Long productId,

            @RequestBody
            @Valid
            UpdateInventoryRequest request
    ) {

        return managerInventoryService
                .updateInventory(
                        storeId,
                        productId,
                        request
                );
    }
    @GetMapping("/stores")
    public List<ManagerStoreResponse> getStores() {

        return managerInventoryService.getAllStores();

    }
}