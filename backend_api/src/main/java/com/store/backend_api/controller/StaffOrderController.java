package com.store.backend_api.controller;

import com.store.backend_api.dto.stafforder.StaffOrderResponse;
import com.store.backend_api.service.stafforder.StaffOrderService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/staff/orders")
@RequiredArgsConstructor
public class StaffOrderController {

    private final StaffOrderService
            staffOrderService;

    @GetMapping("/pending")
    public List<StaffOrderResponse>
    pendingOrders() {

        return staffOrderService
                .getPendingOrders();

    }

    @PutMapping("/{orderId}/accept")
    public StaffOrderResponse
    acceptOrder(
            @PathVariable Long orderId
    ) {

        return staffOrderService
                .acceptOrder(orderId);

    }

    @PutMapping("/{orderId}/complete")
    public StaffOrderResponse
    completeOrder(
            @PathVariable Long orderId
    ) {

        return staffOrderService
                .completeOrder(orderId);

    }

}