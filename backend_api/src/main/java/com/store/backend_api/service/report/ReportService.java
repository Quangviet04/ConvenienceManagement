package com.store.backend_api.service.report;

import com.store.backend_api.dto.report.CreateInventoryReportRequest;
import com.store.backend_api.dto.report.InventoryReportResponse;

public interface ReportService {

    InventoryReportResponse createReport(
            CreateInventoryReportRequest request
    );

}