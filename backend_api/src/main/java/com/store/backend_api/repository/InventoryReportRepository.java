package com.store.backend_api.repository;

import com.store.backend_api.entity.InventoryReportEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface InventoryReportRepository
        extends JpaRepository<InventoryReportEntity, Long> {
}