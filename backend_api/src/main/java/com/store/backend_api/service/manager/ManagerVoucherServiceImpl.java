package com.store.backend_api.service.manager;

import com.store.backend_api.dto.manager.CreateVoucherRequest;
import com.store.backend_api.dto.manager.ManagerVoucherResponse;
import com.store.backend_api.dto.manager.UpdateVoucherRequest;
import com.store.backend_api.entity.VoucherEntity;
import com.store.backend_api.entity.enums.VoucherStatus;
import com.store.backend_api.repository.VoucherRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.List;

@Service
@RequiredArgsConstructor
public class ManagerVoucherServiceImpl
        implements ManagerVoucherService {

    private final VoucherRepository voucherRepository;

    @Override
    public List<ManagerVoucherResponse> getAllVouchers() {

        return voucherRepository.findAll()
                .stream()
                .map(this::mapToResponse)
                .toList();
    }

    private ManagerVoucherResponse mapToResponse(
            VoucherEntity voucher
    ) {

        return ManagerVoucherResponse.builder()
                .voucherId(voucher.getVoucherId())
                .voucherCode(voucher.getVoucherCode())
                .discountAmount(voucher.getDiscountAmount())
                .minOrderValue(voucher.getMinOrderValue())
                .startDate(voucher.getStartDate())
                .endDate(voucher.getEndDate())
                .status(voucher.getStatus())
                .build();
    }
    @Override
    public List<ManagerVoucherResponse> searchVoucher(
            String keyword
    ) {

        return voucherRepository
                .findByVoucherCodeContainingIgnoreCase(keyword)
                .stream()
                .map(this::mapToResponse)
                .toList();
    }
    @Override
    public ManagerVoucherResponse createVoucher(
            CreateVoucherRequest request
    ) {

        if (voucherRepository.findByVoucherCode(
                request.getVoucherCode()
        ).isPresent()) {

            throw new RuntimeException(
                    "Voucher code already exists");
        }

        VoucherEntity voucher = VoucherEntity.builder()
                .voucherCode(request.getVoucherCode())
                .discountAmount(request.getDiscountAmount())
                .minOrderValue(request.getMinOrderValue())
                .startDate(request.getStartDate())
                .endDate(request.getEndDate())
                .status(VoucherStatus.ACTIVE)
                .build();

        voucher = voucherRepository.save(voucher);

        return mapToResponse(voucher);
    }
    @Override
    public ManagerVoucherResponse updateVoucher(
            Long voucherId,
            UpdateVoucherRequest request
    ) {

        VoucherEntity voucher = voucherRepository
                .findById(voucherId)
                .orElseThrow(() ->
                        new RuntimeException("Voucher not found"));

        voucherRepository.findByVoucherCode(
                        request.getVoucherCode())
                .ifPresent(v -> {

                    if (!v.getVoucherId().equals(voucherId)) {

                        throw new RuntimeException(
                                "Voucher code already exists");
                    }
                });

        if (request.getEndDate()
                .isBefore(request.getStartDate())) {

            throw new RuntimeException(
                    "End date must be after start date");
        }

        if (request.getDiscountAmount()
                .compareTo(BigDecimal.ZERO) <= 0) {

            throw new RuntimeException(
                    "Discount amount must be greater than 0");
        }

        voucher.setVoucherCode(request.getVoucherCode());

        voucher.setDiscountAmount(
                request.getDiscountAmount());

        voucher.setMinOrderValue(
                request.getMinOrderValue());

        voucher.setStartDate(
                request.getStartDate());

        voucher.setEndDate(
                request.getEndDate());

        voucher = voucherRepository.save(voucher);

        return mapToResponse(voucher);
    }
    @Override
    public ManagerVoucherResponse updateVoucherStatus(
            Long voucherId,
            VoucherStatus status
    ) {

        VoucherEntity voucher = voucherRepository
                .findById(voucherId)
                .orElseThrow(() ->
                        new RuntimeException("Voucher not found"));

        voucher.setStatus(status);

        voucher = voucherRepository.save(voucher);

        return mapToResponse(voucher);
    }
    @Override
    public List<ManagerVoucherResponse> filterVoucher(
            VoucherStatus status
    ) {

        return voucherRepository
                .findByStatus(status)
                .stream()
                .map(this::mapToResponse)
                .toList();
    }
}