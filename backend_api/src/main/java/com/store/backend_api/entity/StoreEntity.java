    package com.store.backend_api.entity;

    import com.store.backend_api.entity.enums.StoreStatus;
    import jakarta.persistence.*;
    import lombok.*;

    @Getter
    @Setter
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    @Entity
    @Table(name = "stores")
    public class StoreEntity {

        @Id
        @GeneratedValue(strategy = GenerationType.IDENTITY)
        @Column(name = "store_id")
        private Integer storeId;

        @Column(name = "store_name")
        private String storeName;

        private String address;

        @Enumerated(EnumType.STRING)
        private StoreStatus status;
    }