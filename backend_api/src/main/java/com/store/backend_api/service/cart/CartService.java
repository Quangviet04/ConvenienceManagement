package com.store.backend_api.service.cart;

import com.store.backend_api.dto.cart.AddToCartRequest;
import com.store.backend_api.dto.cart.CartResponse;

public interface CartService {

    void addToCart(AddToCartRequest request);

    CartResponse getCart(Long customerId);

    void removeItem(Long cartItemId);
}
