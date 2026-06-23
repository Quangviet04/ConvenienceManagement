package com.store.backend_api.repository;

import com.store.backend_api.entity.CartEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface CartRepository
        extends JpaRepository<CartEntity, Long> {

    Optional<CartEntity> findByCustomerCustomerId(Long customerId);
}