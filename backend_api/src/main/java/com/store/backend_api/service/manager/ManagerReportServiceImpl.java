package com.store.backend_api.service.manager;

import com.store.backend_api.dto.manager.ManagerReportResponse;
import com.store.backend_api.entity.InventoryReportEntity;
import com.store.backend_api.entity.enums.ReportType;
import com.store.backend_api.repository.InventoryReportRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ManagerReportServiceImpl
        implements ManagerReportService {

    private final InventoryReportRepository reportRepository;

    @Override
    public List<ManagerReportResponse> getAllReports() {

        return reportRepository.findAll()
                .stream()
                .map(this::mapToResponse)
                .toList();

    }

    @Override
    public List<ManagerReportResponse> searchReports(
            String keyword
    ) {

        return reportRepository.searchReports(keyword)
                .stream()
                .map(this::mapToResponse)
                .toList();

    }

    @Override
    public List<ManagerReportResponse> filterByStore(
            Integer storeId
    ) {

        return reportRepository
                .findByStoreStoreId(storeId)
                .stream()
                .map(this::mapToResponse)
                .toList();

    }

    @Override
    public List<ManagerReportResponse> filterByType(
            ReportType type
    ) {

        return reportRepository
                .findByReportType(type)
                .stream()
                .map(this::mapToResponse)
                .toList();

    }

    @Override
    public ManagerReportResponse getReportDetail(
            Long reportId
    ) {

        InventoryReportEntity report =
                reportRepository.findById(reportId)
                        .orElseThrow(() ->
                                new RuntimeException("Report not found"));

        return mapToResponse(report);

    }

    private ManagerReportResponse mapToResponse(
            InventoryReportEntity report
    ) {

        return ManagerReportResponse.builder()
                .reportId(report.getReportId())
                .productName(report.getProduct().getProductName())
                .storeName(report.getStore().getStoreName())
                .staffName(report.getStaff().getUser().getFullName())
                .reportType(report.getReportType())
                .quantity(report.getQuantity())
                .note(report.getNote())
                .createdAt(report.getCreatedAt())
                .build();

    }

}