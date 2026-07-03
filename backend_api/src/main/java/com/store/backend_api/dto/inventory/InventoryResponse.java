package com.store.backend_api.dto.inventory;

import lombok.*;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class InventoryResponse {

    private Long productId;

    private String productName;

    private String barcode;

    private Integer quantity;
}