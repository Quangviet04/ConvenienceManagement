package com.store.backend_api.dto.manager;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class UpdateStaffRequest {

    @NotNull
    private Integer storeId;

    @NotBlank
    private String position;
}