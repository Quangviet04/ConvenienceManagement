package com.store.backend_api.dto.manager;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Getter
@Setter
public class UpdateVoucherRequest {

    @NotBlank
    private String voucherCode;

    @NotNull
    private BigDecimal discountAmount;

    @NotNull
    private BigDecimal minOrderValue;

    @NotNull
    private LocalDateTime startDate;

    @NotNull
    private LocalDateTime endDate;
}