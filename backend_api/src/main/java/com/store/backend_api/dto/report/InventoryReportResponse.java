package com.store.backend_api.dto.report;

import lombok.*;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class InventoryReportResponse {

    private Long reportId;

    private String productName;

    private String reportType;

    private Integer quantity;

    private String note;

}