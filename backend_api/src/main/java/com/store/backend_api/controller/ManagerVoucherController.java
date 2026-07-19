package com.store.backend_api.controller;

import com.store.backend_api.dto.manager.CreateVoucherRequest;
import com.store.backend_api.dto.manager.ManagerVoucherResponse;
import com.store.backend_api.dto.manager.UpdateVoucherRequest;
import com.store.backend_api.entity.enums.VoucherStatus;
import com.store.backend_api.service.manager.ManagerVoucherService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/manager/vouchers")
@RequiredArgsConstructor
public class ManagerVoucherController {

    private final ManagerVoucherService managerVoucherService;

    @GetMapping
    public List<ManagerVoucherResponse> getVouchers() {

        return managerVoucherService.getAllVouchers();
    }
    @GetMapping("/search")
    public List<ManagerVoucherResponse> searchVoucher(
            @RequestParam String keyword
    ) {
        return managerVoucherService.searchVoucher(keyword);
    }
    @PostMapping
    public ManagerVoucherResponse createVoucher(
            @Valid
            @RequestBody
            CreateVoucherRequest request
    ) {

        return managerVoucherService
                .createVoucher(request);

    }
    @PutMapping("/{voucherId}")
    public ManagerVoucherResponse updateVoucher(

            @PathVariable
            Long voucherId,

            @Valid
            @RequestBody
            UpdateVoucherRequest request
    ) {

        return managerVoucherService
                .updateVoucher(
                        voucherId,
                        request
                );
    }
    @PatchMapping("/{voucherId}/status")
    public ManagerVoucherResponse updateStatus(

            @PathVariable
            Long voucherId,

            @RequestParam
            VoucherStatus status
    ) {

        return managerVoucherService
                .updateVoucherStatus(
                        voucherId,
                        status
                );
    }
    @GetMapping("/filter")
    public List<ManagerVoucherResponse> filterVoucher(

            @RequestParam
            VoucherStatus status
    ) {

        return managerVoucherService
                .filterVoucher(status);

    }
}