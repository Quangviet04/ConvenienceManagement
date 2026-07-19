package com.store.backend_api.repository;

import com.store.backend_api.entity.InventoryReportEntity;
import com.store.backend_api.entity.enums.ReportType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface InventoryReportRepository
        extends JpaRepository<InventoryReportEntity, Long> {

    @Query("""
        SELECT r
        FROM InventoryReportEntity r
        WHERE
            LOWER(r.product.productName) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(r.store.storeName) LIKE LOWER(CONCAT('%', :keyword, '%'))
            OR LOWER(r.staff.user.fullName) LIKE LOWER(CONCAT('%', :keyword, '%'))
    """)
    List<InventoryReportEntity> searchReports(
            @Param("keyword") String keyword
    );

    List<InventoryReportEntity> findByStoreStoreId(
            Integer storeId
    );

    List<InventoryReportEntity> findByReportType(
            ReportType reportType
    );

}