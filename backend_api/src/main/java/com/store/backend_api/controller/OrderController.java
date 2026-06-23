package com.store.backend_api.controller;

import com.store.backend_api.dto.order.CheckoutRequest;
import com.store.backend_api.dto.order.OrderDetailResponse;
import com.store.backend_api.dto.order.OrderHistoryResponse;
import com.store.backend_api.dto.order.OrderResponse;
import com.store.backend_api.service.order.OrderService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/orders")
@RequiredArgsConstructor
public class OrderController {

    private final OrderService orderService;

    @PostMapping("/checkout")
    public OrderResponse checkout(
            @RequestBody CheckoutRequest request
    ) {

        return orderService.checkout(request);
    }

    @GetMapping("/history/{customerId}")
    public List<OrderHistoryResponse> getOrderHistory(
            @PathVariable Integer customerId
    ) {

        return orderService.getOrderHistory(customerId);
    }

    @GetMapping("/{orderId}")
    public OrderDetailResponse getOrderDetail(
            @PathVariable Long orderId
    ) {

        return orderService.getOrderDetail(orderId);
    }
}