package com.store.backend_api.repository;

import com.store.backend_api.entity.OrderEntity;
import com.store.backend_api.entity.enums.OrderStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.math.BigDecimal;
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
    @Query("""
SELECT COALESCE(SUM(o.finalAmount),0)
FROM OrderEntity o
WHERE o.orderStatus =
com.store.backend_api.entity.enums.OrderStatus.Completed
""")
    BigDecimal getTotalRevenue();

    @Query("""
SELECT COUNT(o)
FROM OrderEntity o
WHERE o.orderStatus =
com.store.backend_api.entity.enums.OrderStatus.Completed
""")
    Long getTotalOrders();

}