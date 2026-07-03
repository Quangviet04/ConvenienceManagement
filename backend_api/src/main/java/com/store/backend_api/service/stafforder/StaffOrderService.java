package com.store.backend_api.service.stafforder;

import com.store.backend_api.dto.stafforder.StaffOrderResponse;

import java.util.List;

public interface StaffOrderService {

    List<StaffOrderResponse> getPendingOrders();

    StaffOrderResponse acceptOrder(Long orderId);

    StaffOrderResponse completeOrder(Long orderId);

}