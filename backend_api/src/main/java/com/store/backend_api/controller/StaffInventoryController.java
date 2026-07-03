package com.store.backend_api.controller;

import com.store.backend_api.dto.inventory.InventoryResponse;
import com.store.backend_api.service.inventory.InventoryService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/staff/inventory")
@RequiredArgsConstructor
public class StaffInventoryController {

    private final InventoryService inventoryService;

    @GetMapping("/{storeId}")
    public List<InventoryResponse>
    getInventory(
            @PathVariable Integer storeId
    ) {

        return inventoryService
                .getInventory(storeId);
    }
}