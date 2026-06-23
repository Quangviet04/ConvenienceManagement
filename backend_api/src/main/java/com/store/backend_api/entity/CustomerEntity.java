package com.store.backend_api.entity;

import com.store.backend_api.entity.enums.MembershipTier;
import jakarta.persistence.*;
import lombok.*;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "customers")
public class CustomerEntity {

    @Id
    @Column(name = "customer_id")
    private Integer customerId;

    @OneToOne
    @MapsId
    @JoinColumn(name = "customer_id")
    private UserEntity user;

    @Column(name = "loyalty_points")
    private Integer loyaltyPoints;

    @Enumerated(EnumType.STRING)
    private MembershipTier tier;
}