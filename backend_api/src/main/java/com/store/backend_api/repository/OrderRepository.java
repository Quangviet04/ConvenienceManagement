package com.store.backend_api.repository;

import com.store.backend_api.entity.OrderEntity;
import com.store.backend_api.entity.enums.OrderStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface OrderRepository
        extends JpaRepository<OrderEntity, Long> {

    List<OrderEntity>
    findByCustomerCustomerId(Integer customerId);

    List<OrderEntity>
    findByOrderStatus(OrderStatus status);

    List<OrderEntity>
    findByOrderStatusIn(
            List<OrderStatus> statuses
    );

}