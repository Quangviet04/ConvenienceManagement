package com.store.backend_api.controller;

import com.store.backend_api.dto.manager.ManagerDashboardResponse;
import com.store.backend_api.service.manager.ManagerDashboardService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/manager/dashboard")
@RequiredArgsConstructor
public class ManagerDashboardController {

    private final ManagerDashboardService managerDashboardService;

    @GetMapping
    public ManagerDashboardResponse getDashboard() {

        return managerDashboardService.getDashboard();

    }

}