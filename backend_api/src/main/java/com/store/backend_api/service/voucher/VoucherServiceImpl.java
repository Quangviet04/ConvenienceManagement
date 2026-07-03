package com.store.backend_api.service.voucher;

import com.store.backend_api.dto.voucher.VoucherResponse;
import com.store.backend_api.entity.enums.VoucherStatus;
import com.store.backend_api.repository.VoucherRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class VoucherServiceImpl
        implements VoucherService {

    private final VoucherRepository
            voucherRepository;

    @Override
    public List<VoucherResponse>
    getAllVoucher() {

        return voucherRepository
                .findAll()
                .stream()
                .filter(v ->
                        v.getStatus()
                                == VoucherStatus.ACTIVE
                )
                .map(v ->
                        VoucherResponse.builder()
                                .voucherId(
                                        v.getVoucherId()
                                )
                                .voucherCode(
                                        v.getVoucherCode()
                                )
                                .discountAmount(
                                        v.getDiscountAmount()
                                )
                                .minOrderValue(
                                        v.getMinOrderValue()
                                )
                                .build()
                )
                .toList();
    }
}