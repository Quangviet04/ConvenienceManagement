package com.store.backend_api.repository;

import com.store.backend_api.entity.FeedbackEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface FeedbackRepository
        extends JpaRepository<FeedbackEntity, Long> {

    Optional<FeedbackEntity>
    findByOrderOrderId(Long orderId);
}