package com.store.backend_api.dto.manager;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;

@Getter
@Setter
public class CreateProductRequest {
    @NotNull
    private long categoryId;
    @NotBlank
    private  String productName;
    @NotBlank
    private  String barcode;
    @NotNull
    private  BigDecimal basePrice;

    private  String imageUrl;
}
