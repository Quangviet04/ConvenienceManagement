package com.store.backend_api.service.cart;

import com.store.backend_api.dto.cart.*;
import com.store.backend_api.entity.*;
import com.store.backend_api.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
public class CartServiceImpl implements CartService {

    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;
    private final CustomerRepository customerRepository;
    private final ProductRepository productRepository;

    @Override
    public void addToCart(AddToCartRequest request) {

        CustomerEntity customer =
                customerRepository
                        .findById(
                                request.getCustomerId().intValue()
                        )
                        .orElseThrow(
                                () -> new RuntimeException("Customer not found")
                        );
        ProductEntity product =
                productRepository
                        .findById(request.getProductId())
                        .orElseThrow(
                                () -> new RuntimeException("Product not found")
                        );

        CartEntity cart =
                cartRepository
                        .findByCustomerCustomerId(
                                request.getCustomerId()
                        )
                        .orElseGet(() -> {

                            CartEntity newCart =
                                    CartEntity.builder()
                                            .customer(customer)
                                            .createdAt(LocalDateTime.now())
                                            .build();

                            return cartRepository.save(newCart);
                        });

        CartItemEntity item =
                CartItemEntity.builder()
                        .cart(cart)
                        .product(product)
                        .quantity(request.getQuantity())
                        .build();

        cartItemRepository.save(item);
    }

    @Override
    public CartResponse getCart(Long customerId) {

        CartEntity cart =
                cartRepository
                        .findByCustomerCustomerId(customerId)
                        .orElseThrow(
                                () -> new RuntimeException("Cart not found")
                        );

        List<CartItemEntity> items =
                cartItemRepository
                        .findByCartCartId(cart.getCartId());

        List<CartItemResponse> responses =
                items.stream()
                        .map(item -> {

                            BigDecimal subtotal =
                                    item.getProduct()
                                            .getBasePrice()
                                            .multiply(
                                                    BigDecimal.valueOf(
                                                            item.getQuantity()
                                                    )
                                            );

                            return CartItemResponse.builder()
                                    .cartItemId(item.getCartItemId())
                                    .productId(
                                            item.getProduct().getProductId()
                                    )
                                    .productName(
                                            item.getProduct().getProductName()
                                    )
                                    .quantity(item.getQuantity())
                                    .price(
                                            item.getProduct().getBasePrice()
                                    )
                                    .subtotal(subtotal)
                                    .build();
                        })
                        .toList();

        BigDecimal total =
                responses.stream()
                        .map(CartItemResponse::getSubtotal)
                        .reduce(
                                BigDecimal.ZERO,
                                BigDecimal::add
                        );

        return CartResponse.builder()
                .cartId(cart.getCartId())
                .customerId(customerId)
                .items(responses)
                .total(total)
                .build();
    }

    @Override
    public void removeItem(Long cartItemId) {

        cartItemRepository.deleteById(cartItemId);
    }
}