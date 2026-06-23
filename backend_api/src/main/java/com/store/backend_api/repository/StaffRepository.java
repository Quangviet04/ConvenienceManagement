package com.store.backend_api.repository;

import com.store.backend_api.entity.StaffEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface StaffRepository
        extends JpaRepository<StaffEntity, Long> {
}