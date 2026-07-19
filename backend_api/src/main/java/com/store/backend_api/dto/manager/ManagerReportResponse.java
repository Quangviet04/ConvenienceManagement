package com.store.backend_api.dto.manager;

import com.store.backend_api.entity.enums.ReportType;
import lombok.*;

import java.time.LocalDateTime;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ManagerReportResponse {

    private Long reportId;

    private String productName;

    private String storeName;

    private String staffName;

    private ReportType reportType;

    private Integer quantity;

    private String note;

    private LocalDateTime createdAt;

}