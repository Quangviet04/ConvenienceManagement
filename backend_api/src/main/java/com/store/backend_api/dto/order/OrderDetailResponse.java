package com.store.backend_api.dto.order;

import lombok.*;

import java.math.BigDecimal;
import java.util.List;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class OrderDetailResponse {

    private Long orderId;

    private BigDecimal totalAmount;

    private BigDecimal finalAmount;

    private String paymentStatus;

    private String orderStatus;

    private List<OrderDetailItemResponse> items;
}
