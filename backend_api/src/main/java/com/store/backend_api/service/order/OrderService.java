package com.store.backend_api.service.order;

import com.store.backend_api.dto.order.CheckoutRequest;
import com.store.backend_api.dto.order.OrderDetailResponse;
import com.store.backend_api.dto.order.OrderHistoryResponse;
import com.store.backend_api.dto.order.OrderResponse;

import java.util.List;

public interface OrderService {

    // Checkout
    OrderResponse checkout(
            CheckoutRequest request
    );

    // Order History
    List<OrderHistoryResponse>
    getOrderHistory(Integer customerId);

    // Order Detail
    OrderDetailResponse
    getOrderDetail(Long orderId);
}