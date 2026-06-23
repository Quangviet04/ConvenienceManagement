package com.store.backend_api.entity;

import jakarta.persistence.Embeddable;
import lombok.*;

import java.io.Serializable;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode
@Embeddable
public class StoreInventoryId implements Serializable {

    private Long storeId;

    private Long productId;
}