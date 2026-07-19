package com.store.backend_api.dto.manager;

import lombok.*;

import java.math.BigDecimal;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ManagerDashboardResponse {

    private BigDecimal totalRevenue;

    private Long totalOrders;

    private Long totalProducts;

    private Long totalStaff;

    private Long totalStores;

}