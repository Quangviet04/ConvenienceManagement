package com.store.backend_api.repository;

import com.store.backend_api.entity.ShiftEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface ShiftRepository
        extends JpaRepository<ShiftEntity, Long> {

    Optional<ShiftEntity>
    findTopByStaffStaffIdAndCheckOutTimeIsNullOrderByCheckInTimeDesc(
            Long staffId
    );

    List<ShiftEntity>
    findByStaffStaffIdOrderByCheckInTimeDesc(
            Long staffId
    );
}