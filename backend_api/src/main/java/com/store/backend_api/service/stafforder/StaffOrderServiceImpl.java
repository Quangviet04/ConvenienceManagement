package com.store.backend_api.service.stafforder;

import com.store.backend_api.dto.stafforder.StaffOrderResponse;
import com.store.backend_api.entity.OrderEntity;
import com.store.backend_api.entity.enums.OrderStatus;
import com.store.backend_api.repository.OrderRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class StaffOrderServiceImpl
        implements StaffOrderService {

    private final OrderRepository orderRepository;

    @Override
    public List<StaffOrderResponse>
    getPendingOrders() {

        return orderRepository
                .findByOrderStatusIn(
                        List.of( OrderStatus.Pending,
                                        OrderStatus.Preparing
                        )
                )
                .stream()
                .map(this::toResponse)
                .toList();
    }

    @Override
    public StaffOrderResponse
    acceptOrder(Long orderId) {

        OrderEntity order =
                orderRepository
                        .findById(orderId)
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Order not found"
                                )
                        );

        if (order.getOrderStatus()
                != OrderStatus.Pending) {

            throw new RuntimeException(
                    "Order is not pending"
            );

        }

        order.setOrderStatus(
                OrderStatus.Preparing
        );

        order =
                orderRepository.save(order);

        return toResponse(order);
    }

    @Override
    public StaffOrderResponse
    completeOrder(Long orderId) {

        OrderEntity order =
                orderRepository
                        .findById(orderId)
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Order not found"
                                )
                        );

        if (order.getOrderStatus()
                != OrderStatus.Preparing) {

            throw new RuntimeException(
                    "Order is not preparing"
            );

        }

        order.setOrderStatus(
                OrderStatus.Completed
        );

        order =
                orderRepository.save(order);

        return toResponse(order);
    }

    private StaffOrderResponse
    toResponse(
            OrderEntity order
    ) {

        return StaffOrderResponse
                .builder()
                .orderId(
                        order.getOrderId()
                )
                .customerName(
                        order.getCustomer()
                                .getUser()
                                .getFullName()
                )
                .totalAmount(
                        order.getFinalAmount()
                )
                .orderStatus(
                        order.getOrderStatus()
                                .name()
                )
                .paymentStatus(
                        order.getPaymentStatus()
                                .name()
                )
                .build();

    }

}