package com.store.backend_api.dto.manager;

import lombok.*;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ManagerInventoryResponse {

    private Integer storeId;

    private String storeName;

    private Long productId;

    private String productName;

    private Integer quantity;

    private Integer minimumThreshold;

    private String inventoryStatus;
}