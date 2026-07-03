package com.store.backend_api.service.shift;

import com.store.backend_api.dto.shift.CloseShiftRequest;
import com.store.backend_api.dto.shift.OpenShiftRequest;
import com.store.backend_api.dto.shift.ShiftResponse;
import com.store.backend_api.entity.ShiftEntity;
import com.store.backend_api.entity.StaffEntity;
import com.store.backend_api.repository.ShiftRepository;
import com.store.backend_api.repository.StaffRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
public class ShiftServiceImpl
        implements ShiftService {

    private final ShiftRepository shiftRepository;

    private final StaffRepository staffRepository;

    @Override
    public ShiftResponse openShift(
            OpenShiftRequest request
    ) {

        ShiftEntity openedShift =
                shiftRepository
                        .findTopByStaffStaffIdAndCheckOutTimeIsNullOrderByCheckInTimeDesc(
                                request.getStaffId()
                        )
                        .orElse(null);

        if (openedShift != null) {

            throw new RuntimeException(
                    "Shift already opened"
            );

        }

        StaffEntity staff =
                staffRepository
                        .findById(
                                request.getStaffId()
                        )
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Staff not found"
                                )
                        );

        ShiftEntity shift =
                ShiftEntity.builder()
                        .staff(staff)
                        .checkInTime(
                                LocalDateTime.now()
                        )
                        .startingCash(
                                request.getStartingCash()
                        )
                        .build();

        shift = shiftRepository.save(shift);

        return toResponse(shift);

    }

    @Override
    public ShiftResponse closeShift(
            CloseShiftRequest request
    ) {

        ShiftEntity shift =
                shiftRepository
                        .findById(
                                request.getShiftId()
                        )
                        .orElseThrow(
                                () -> new RuntimeException(
                                        "Shift not found"
                                )
                        );

        shift.setCheckOutTime(
                LocalDateTime.now()
        );

        shift.setEndingCash(
                request.getEndingCash()
        );

        shift = shiftRepository.save(
                shift
        );

        return toResponse(
                shift
        );

    }

    @Override
    public List<ShiftResponse>
    getHistory(
            Long staffId
    ) {

        return shiftRepository
                .findByStaffStaffIdOrderByCheckInTimeDesc(
                        staffId
                )
                .stream()
                .map(this::toResponse)
                .toList();

    }

    private ShiftResponse
    toResponse(
            ShiftEntity shift
    ) {

        return ShiftResponse.builder()
                .shiftId(
                        shift.getShiftId()
                )
                .staffId(
                        shift.getStaff()
                                .getStaffId()
                )
                .checkInTime(
                        shift.getCheckInTime()
                )
                .checkOutTime(
                        shift.getCheckOutTime()
                )
                .startingCash(
                        shift.getStartingCash()
                )
                .endingCash(
                        shift.getEndingCash()
                )
                .build();

    }

}