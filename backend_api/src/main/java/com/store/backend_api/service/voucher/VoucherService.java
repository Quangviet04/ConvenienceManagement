package com.store.backend_api.service.voucher;

import com.store.backend_api.dto.voucher.VoucherResponse;

import java.util.List;

public interface VoucherService {

    List<VoucherResponse> getAllVoucher();
}