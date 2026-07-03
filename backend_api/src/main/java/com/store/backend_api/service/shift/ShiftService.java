package com.store.backend_api.service.shift;

import com.store.backend_api.dto.shift.CloseShiftRequest;
import com.store.backend_api.dto.shift.OpenShiftRequest;
import com.store.backend_api.dto.shift.ShiftResponse;

import java.util.List;

public interface ShiftService {

    ShiftResponse openShift(
            OpenShiftRequest request
    );

    ShiftResponse closeShift(
            CloseShiftRequest request
    );

    List<ShiftResponse> getHistory(
            Long staffId
    );

}