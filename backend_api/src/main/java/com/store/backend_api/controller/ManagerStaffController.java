package com.store.backend_api.controller;

import com.store.backend_api.dto.manager.ManagerStaffResponse;
import com.store.backend_api.dto.manager.ManagerStoreResponse;
import com.store.backend_api.dto.manager.UpdateStaffRequest;
import com.store.backend_api.entity.enums.UserStatus;
import com.store.backend_api.service.manager.ManagerStaffService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/manager/staffs")
@RequiredArgsConstructor
public class ManagerStaffController {

    private final ManagerStaffService managerStaffService;

    @GetMapping
    public List<ManagerStaffResponse> getAllStaff() {

        return managerStaffService.getAllStaff();

    }

    @GetMapping("/search")
    public List<ManagerStaffResponse> searchStaff(

            @RequestParam
            String keyword

    ) {

        return managerStaffService.searchStaff(
                keyword
        );

    }

    @GetMapping("/store")
    public List<ManagerStaffResponse> filterByStore(

            @RequestParam
            Integer storeId

    ) {

        return managerStaffService.filterByStore(
                storeId
        );

    }
    @PutMapping("/{staffId}")
    public ManagerStaffResponse updateStaff(

            @PathVariable
            Long staffId,

            @RequestBody
            @Valid
            UpdateStaffRequest request

    ){

        return managerStaffService.updateStaff(

                staffId,

                request

        );

    }
    @PatchMapping("/{staffId}/status")
    public ManagerStaffResponse updateStatus(

            @PathVariable
            Long staffId,

            @RequestParam
            UserStatus status

    ){

        return managerStaffService.updateStatus(

                staffId,

                status

        );
    }
    @GetMapping("/stores")
    public List<ManagerStoreResponse> getStores() {

        return managerStaffService.getAllStores();

    }

}