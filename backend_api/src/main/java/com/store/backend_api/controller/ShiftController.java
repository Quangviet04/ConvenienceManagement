package com.store.backend_api.controller;

import com.store.backend_api.dto.shift.CloseShiftRequest;
import com.store.backend_api.dto.shift.OpenShiftRequest;
import com.store.backend_api.dto.shift.ShiftResponse;
import com.store.backend_api.service.shift.ShiftService;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/staff/shifts")
@RequiredArgsConstructor
public class ShiftController {

    private final ShiftService shiftService;

    @PostMapping("/open")
    public ShiftResponse openShift(
            @RequestBody
            OpenShiftRequest request
    ) {

        return shiftService
                .openShift(request);

    }

    @PostMapping("/close")
    public ShiftResponse closeShift(
            @RequestBody
            CloseShiftRequest request
    ) {

        return shiftService
                .closeShift(request);

    }

    @GetMapping("/{staffId}")
    public List<ShiftResponse>
    history(
            @PathVariable Long staffId
    ) {

        return shiftService
                .getHistory(
                        staffId
                );

    }

}