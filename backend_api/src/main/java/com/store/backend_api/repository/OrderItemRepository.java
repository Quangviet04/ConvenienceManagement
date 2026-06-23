package com.store.backend_api.repository;

import com.store.backend_api.entity.OrderItemEntity;
import com.store.backend_api.entity.OrderItemId;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface OrderItemRepository
        extends JpaRepository<OrderItemEntity, OrderItemId> {

    List<OrderItemEntity>
    findByOrderOrderId(Long orderId);
}