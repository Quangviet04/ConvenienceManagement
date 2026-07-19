package com.store.backend_api.dto.manager;

import com.store.backend_api.entity.enums.UserStatus;
import lombok.*;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ManagerStaffResponse {

    private Long staffId;

    private String fullName;

    private String phoneNumber;

    private String position;

    private Integer storeId;

    private String storeName;

    private UserStatus status;
}