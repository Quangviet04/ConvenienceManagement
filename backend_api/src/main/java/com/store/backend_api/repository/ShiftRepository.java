package com.store.backend_api.repository;

import com.store.backend_api.entity.ShiftEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ShiftRepository
        extends JpaRepository<ShiftEntity, Long> {
}