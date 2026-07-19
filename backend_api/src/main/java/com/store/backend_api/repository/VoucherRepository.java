package com.store.backend_api.repository;

import com.store.backend_api.entity.VoucherEntity;
import com.store.backend_api.entity.enums.VoucherStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface VoucherRepository
        extends JpaRepository<VoucherEntity, Long> {

    Optional<VoucherEntity> findByVoucherCode(String voucherCode);
    List<VoucherEntity> findByVoucherCodeContainingIgnoreCase(
            String keyword
    );
    List<VoucherEntity> findByStatus(
            VoucherStatus status
    );
}