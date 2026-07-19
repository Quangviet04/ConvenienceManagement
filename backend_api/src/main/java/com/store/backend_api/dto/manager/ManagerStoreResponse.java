package com.store.backend_api.dto.manager;

import lombok.*;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ManagerStoreResponse {

    private Integer storeId;

    private String storeName;
}