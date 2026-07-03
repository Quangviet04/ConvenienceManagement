package com.store.backend_api.dto.voucher;

import lombok.*;

import java.math.BigDecimal;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VoucherResponse {

    private Long voucherId;

    private String voucherCode;

    private BigDecimal discountAmount;

    private BigDecimal minOrderValue;
}