package com.store.backend_api.dto.order;

import com.store.backend_api.entity.enums.OrderType;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class CheckoutRequest {

    private Long customerId;

    private Integer  storeId;

    private String voucherCode;

    private OrderType orderType;
}