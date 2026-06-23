package com.store.backend_api.dto.order;

import lombok.*;

import java.math.BigDecimal;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class OrderResponse {

    private Long orderId;

    private BigDecimal totalAmount;

    private BigDecimal finalAmount;

    private String paymentStatus;

    private String orderStatus;
}