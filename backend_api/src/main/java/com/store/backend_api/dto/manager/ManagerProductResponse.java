package com.store.backend_api.dto.manager;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.*;

import java.math.BigDecimal;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ManagerProductResponse {
    private Long productId;
    private long categoryId;
    private String productName;
    private String barcode;
    private BigDecimal basePrice;
    private  String category;

    @JsonProperty("isActive")
    private  boolean isActive;

}
