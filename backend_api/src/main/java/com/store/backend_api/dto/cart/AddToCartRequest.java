package com.store.backend_api.dto.cart;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class AddToCartRequest {

    private Long customerId;

    private Long productId;

    private Integer quantity;
}
