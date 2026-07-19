package com.store.backend_api.dto.manager;

import jakarta.validation.constraints.NotNull;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UpdateInventoryRequest {

    @NotNull
    private Integer quantity;

    @NotNull
    private Integer minimumThreshold;

}