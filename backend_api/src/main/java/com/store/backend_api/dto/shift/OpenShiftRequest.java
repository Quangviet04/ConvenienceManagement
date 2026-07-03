package com.store.backend_api.dto.shift;

import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;

@Getter
@Setter
public class OpenShiftRequest {

    private Long staffId;

    private BigDecimal startingCash;

}