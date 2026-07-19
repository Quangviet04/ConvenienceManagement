package com.store.backend_api.service.manager;

import com.store.backend_api.dto.manager.ManagerReportResponse;
import com.store.backend_api.entity.enums.ReportType;

import java.util.List;

public interface ManagerReportService {

    List<ManagerReportResponse> getAllReports();

    List<ManagerReportResponse> searchReports(
            String keyword
    );

    List<ManagerReportResponse> filterByStore(
            Integer storeId
    );

    List<ManagerReportResponse> filterByType(
            ReportType type
    );

    ManagerReportResponse getReportDetail(
            Long reportId
    );

}