package com.store.backend_api.dto.customer;

import lombok.*;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LoyaltyResponse {

    private Integer customerId;

    private Integer loyaltyPoints;

    private String tier;
}