package com.store.backend_api.dto.shift;

import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ShiftResponse {

    private Long shiftId;

    private Long staffId;

    private LocalDateTime checkInTime;

    private LocalDateTime checkOutTime;

    private BigDecimal startingCash;

    private BigDecimal endingCash;

}