package com.store.backend_api.dto.manager;

import com.store.backend_api.entity.enums.VoucherStatus;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ManagerVoucherResponse {

    private Long voucherId;

    private String voucherCode;

    private BigDecimal discountAmount;

    private BigDecimal minOrderValue;

    private LocalDateTime startDate;

    private LocalDateTime endDate;

    private VoucherStatus status;
}