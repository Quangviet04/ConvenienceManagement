package com.store.backend_api.controller;

import com.store.backend_api.dto.customer.LoyaltyResponse;
import com.store.backend_api.entity.CustomerEntity;
import com.store.backend_api.repository.CustomerRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/customers")
@RequiredArgsConstructor
public class CustomerController {

    private final CustomerRepository customerRepository;

    @GetMapping("/{customerId}/loyalty")
    public LoyaltyResponse getLoyalty(
            @PathVariable Integer customerId
    ) {

        CustomerEntity customer =
                customerRepository
                        .findById(customerId)
                        .orElseThrow();

        return LoyaltyResponse.builder()
                .customerId(customerId)
                .loyaltyPoints(
                        customer.getLoyaltyPoints()
                )
                .tier(
                        customer.getTier().name()
                )
                .build();
    }
}