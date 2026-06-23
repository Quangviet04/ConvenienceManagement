package com.store.backend_api.repository;

import com.store.backend_api.entity.CartItemEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface CartItemRepository
        extends JpaRepository<CartItemEntity, Long> {

    List<CartItemEntity> findByCartCartId(Long cartId);
}