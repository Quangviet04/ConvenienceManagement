package com.store.backend_api.service.report;

import com.store.backend_api.dto.report.CreateInventoryReportRequest;
import com.store.backend_api.dto.report.InventoryReportResponse;
import com.store.backend_api.entity.*;
import com.store.backend_api.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class ReportServiceImpl
        implements ReportService {

    private final InventoryReportRepository
            inventoryReportRepository;

    private final StoreRepository
            storeRepository;

    private final StaffRepository
            staffRepository;

    private final ProductRepository
            productRepository;

    private final StoreInventoryRepository
            storeInventoryRepository;

    @Override
    public InventoryReportResponse createReport(
            CreateInventoryReportRequest request
    ) {

        StoreEntity store =
                storeRepository
                        .findById(
                                request.getStoreId()
                        )
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Store not found"
                                )
                        );

        StaffEntity staff =
                staffRepository
                        .findById(
                                request.getStaffId()
                        )
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Staff not found"
                                )
                        );

        ProductEntity product =
                productRepository
                        .findById(
                                request.getProductId()
                        )
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Product not found"
                                )
                        );

        StoreInventoryEntity inventory =
                storeInventoryRepository
                        .findByStoreStoreIdAndProductProductId(
                                request.getStoreId(),
                                request.getProductId()
                        )
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Inventory not found"
                                )
                        );

        if (inventory.getQuantity()
                < request.getQuantity()) {

            throw new RuntimeException(
                    "Not enough stock"
            );
        }

        inventory.setQuantity(
                inventory.getQuantity()
                        - request.getQuantity()
        );

        storeInventoryRepository.save(
                inventory
        );

        InventoryReportEntity report =
                InventoryReportEntity.builder()
                        .store(store)
                        .staff(staff)
                        .product(product)
                        .reportType(
                                request.getReportType()
                        )
                        .quantity(
                                request.getQuantity()
                        )
                        .note(
                                request.getNote()
                        )
                        .build();

        report =
                inventoryReportRepository
                        .save(report);

        return InventoryReportResponse
                .builder()
                .reportId(
                        report.getReportId()
                )
                .productName(
                        product.getProductName()
                )
                .reportType(
                        report.getReportType().name()
                )
                .quantity(
                        report.getQuantity()
                )
                .note(
                        report.getNote()
                )
                .build();
    }
}