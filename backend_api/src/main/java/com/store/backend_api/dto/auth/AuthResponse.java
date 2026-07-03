package com.store.backend_api.dto.auth;

import lombok.*;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AuthResponse {

    private String accessToken;

    private String role;

    private String fullName;
    private Integer customerId;
    private Long staffId;
    private Integer storeId;
}