package com.store.backend_api.repository;

import com.store.backend_api.entity.OrderEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface OrderRepository
        extends JpaRepository<OrderEntity, Long> {

    List<OrderEntity>
    findByCustomerCustomerId(Integer customerId);
}