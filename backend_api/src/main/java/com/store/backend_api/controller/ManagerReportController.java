package com.store.backend_api.controller;

import com.store.backend_api.dto.manager.ManagerReportResponse;
import com.store.backend_api.entity.enums.ReportType;
import com.store.backend_api.service.manager.ManagerReportService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/manager/reports")
@RequiredArgsConstructor
public class ManagerReportController {

    private final ManagerReportService managerReportService;

    @GetMapping
    public List<ManagerReportResponse> getAllReports() {

        return managerReportService.getAllReports();

    }

    @GetMapping("/search")
    public List<ManagerReportResponse> searchReports(

            @RequestParam
            String keyword

    ) {

        return managerReportService.searchReports(
                keyword
        );

    }

    @GetMapping("/store")
    public List<ManagerReportResponse> filterByStore(

            @RequestParam
            Integer storeId

    ) {

        return managerReportService.filterByStore(
                storeId
        );

    }

    @GetMapping("/type")
    public List<ManagerReportResponse> filterByType(

            @RequestParam
            ReportType type

    ) {

        return managerReportService.filterByType(
                type
        );

    }

    @GetMapping("/{reportId}")
    public ManagerReportResponse getDetail(

            @PathVariable
            Long reportId

    ) {

        return managerReportService.getReportDetail(
                reportId
        );

    }

}