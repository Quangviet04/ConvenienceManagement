package com.store.backend_api.dto.stafforder;

import lombok.*;

import java.math.BigDecimal;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StaffOrderResponse {

    private Long orderId;

    private String customerName;

    private BigDecimal totalAmount;

    private String orderStatus;

    private String paymentStatus;

}