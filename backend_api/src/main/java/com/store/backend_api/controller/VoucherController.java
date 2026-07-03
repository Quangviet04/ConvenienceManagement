package com.store.backend_api.controller;

import com.store.backend_api.dto.voucher.VoucherResponse;
import com.store.backend_api.service.voucher.VoucherService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/vouchers")
@RequiredArgsConstructor
public class VoucherController {

    private final VoucherService
            voucherService;

    @GetMapping
    public List<VoucherResponse>
    getAllVoucher() {

        return voucherService
                .getAllVoucher();
    }
}