package com.store.backend_api.controller;

import com.store.backend_api.dto.cart.AddToCartRequest;
import com.store.backend_api.dto.cart.CartResponse;
import com.store.backend_api.service.cart.CartService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/cart")
@RequiredArgsConstructor
public class CartController {

    private final CartService cartService;

    @PostMapping("/items")
    public String addToCart(
            @RequestBody AddToCartRequest request
    ) {

        cartService.addToCart(request);

        return "Added";
    }

    @GetMapping("/{customerId}")
    public CartResponse getCart(
            @PathVariable Long customerId
    ) {

        return cartService.getCart(customerId);
    }

    @DeleteMapping("/items/{cartItemId}")
    public String removeItem(
            @PathVariable Long cartItemId
    ) {

        cartService.removeItem(cartItemId);

        return "Deleted";
    }
}
