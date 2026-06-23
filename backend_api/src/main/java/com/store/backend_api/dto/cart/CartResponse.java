package com.store.backend_api.dto.cart;

import lombok.*;

import java.math.BigDecimal;
import java.util.List;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CartResponse {

    private Long cartId;

    private Long customerId;

    private List<CartItemResponse> items;

    private BigDecimal total;
}
