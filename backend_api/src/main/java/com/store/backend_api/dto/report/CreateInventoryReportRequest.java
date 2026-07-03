package com.store.backend_api.dto.report;

import com.store.backend_api.entity.enums.ReportType;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class CreateInventoryReportRequest {

    private Integer  storeId;

    private Long staffId;

    private Long productId;

    private ReportType reportType;

    private Integer quantity;

    private String note;

}