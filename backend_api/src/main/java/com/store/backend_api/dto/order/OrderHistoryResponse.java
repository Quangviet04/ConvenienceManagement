package com.store.backend_api.dto.order;

import lombok.*;

import java.math.BigDecimal;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class OrderHistoryResponse {

    private Long orderId;

    private BigDecimal totalAmount;

    private String orderStatus;

    private String paymentStatus;
}