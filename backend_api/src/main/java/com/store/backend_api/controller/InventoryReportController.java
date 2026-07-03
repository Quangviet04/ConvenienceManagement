package com.store.backend_api.controller;

import com.store.backend_api.dto.report.CreateInventoryReportRequest;
import com.store.backend_api.dto.report.InventoryReportResponse;
import com.store.backend_api.service.report.ReportService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/staff/report")
@RequiredArgsConstructor
public class InventoryReportController {

    private final ReportService reportService;

    @PostMapping
    public InventoryReportResponse createReport(
            @RequestBody
            CreateInventoryReportRequest request
    ) {

        return reportService
                .createReport(request);

    }

}