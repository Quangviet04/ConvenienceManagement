package com.store.backend_api.service.manager;

import com.store.backend_api.dto.manager.CreateVoucherRequest;
import com.store.backend_api.dto.manager.ManagerVoucherResponse;
import com.store.backend_api.dto.manager.UpdateVoucherRequest;
import com.store.backend_api.entity.enums.VoucherStatus;

import java.util.List;

public interface ManagerVoucherService {

    List<ManagerVoucherResponse> getAllVouchers();
    List<ManagerVoucherResponse> searchVoucher(
            String keyword
    );
    ManagerVoucherResponse createVoucher(
            CreateVoucherRequest request
    );
    ManagerVoucherResponse updateVoucher(
            Long voucherId,
            UpdateVoucherRequest request
    );
    ManagerVoucherResponse updateVoucherStatus(
            Long voucherId,
            VoucherStatus status
    );
    List<ManagerVoucherResponse> filterVoucher(
            VoucherStatus status
    );
}