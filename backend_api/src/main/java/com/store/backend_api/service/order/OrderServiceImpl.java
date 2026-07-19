package com.store.backend_api.service.order;
import com.store.backend_api.entity.VoucherEntity;
import com.store.backend_api.entity.enums.MembershipTier;
import com.store.backend_api.entity.enums.VoucherStatus;
import com.store.backend_api.dto.cart.CartItemResponse;
import com.store.backend_api.dto.cart.CartResponse;
import com.store.backend_api.dto.order.*;
import com.store.backend_api.entity.*;
import com.store.backend_api.entity.enums.OrderStatus;
import com.store.backend_api.entity.enums.PaymentStatus;
import com.store.backend_api.repository.*;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.math.BigDecimal;
import java.util.List;

@Service
@RequiredArgsConstructor
public class OrderServiceImpl implements OrderService {
    private final VoucherRepository voucherRepository;
    private final StoreInventoryRepository
            storeInventoryRepository;

    private final CartRepository cartRepository;
    private final CartItemRepository cartItemRepository;

    private final CustomerRepository customerRepository;
    private final StoreRepository storeRepository;

    private final OrderRepository orderRepository;
    private final OrderItemRepository orderItemRepository;

    @Override
    public OrderResponse checkout(
            CheckoutRequest request
    ) {
        System.out.println("=================================");
        System.out.println("CHECKOUT START");
        System.out.println("CUSTOMER ID = " + request.getCustomerId());
        System.out.println("STORE ID = " + request.getStoreId());
        System.out.println("ORDER TYPE = " + request.getOrderType());
        System.out.println("VOUCHER CODE = " + request.getVoucherCode());
        System.out.println("=================================");

        CustomerEntity customer =
                customerRepository
                        .findById(
                                request.getCustomerId().intValue()
                        )
                        .orElseThrow();

        StoreEntity store =
                storeRepository
                        .findById(request.getStoreId())
                        .orElseThrow();

        CartEntity cart =
                cartRepository
                        .findByCustomerCustomerId(
                                request.getCustomerId()
                        )
                        .orElseThrow();

        List<CartItemEntity> cartItems =
                cartItemRepository
                        .findByCartCartId(
                                cart.getCartId()
                        );

        BigDecimal total =
                cartItems.stream()
                        .map(item ->
                                item.getProduct()
                                        .getBasePrice()
                                        .multiply(
                                                BigDecimal.valueOf(
                                                        item.getQuantity()
                                                )
                                        )
                        )
                        .reduce(
                                BigDecimal.ZERO,
                                BigDecimal::add
                        );
        System.out.println("TOTAL = " + total);
        BigDecimal finalAmount = total;

        VoucherEntity voucher = null;

        if (request.getVoucherCode() != null
                && !request.getVoucherCode().isBlank()) {
            System.out.println("ENTER VOUCHER BLOCK");


            voucher = voucherRepository
                    .findByVoucherCode(
                            request.getVoucherCode()
                    )
                    .orElseThrow(
                            () -> new RuntimeException(
                                    "Voucher not found"
                            )
                    );
            System.out.println(
                    "FOUND VOUCHER = "
                            + voucher.getVoucherCode()
            );

            System.out.println(
                    "DISCOUNT = "
                            + voucher.getDiscountAmount()
            );

            if (voucher.getStatus()
                    != VoucherStatus.ACTIVE) {

                throw new ResponseStatusException(
                        HttpStatus.BAD_REQUEST,
                        "Voucher is inactive"
                );
            }

            if (total.compareTo(
                    voucher.getMinOrderValue()
            ) < 0) {

                throw new ResponseStatusException(
                        HttpStatus.BAD_REQUEST,
                        "Minimum order value not reached"
                );
            }

            finalAmount =
                    total.subtract(
                            voucher.getDiscountAmount()
                    );
            System.out.println(
                    "AFTER DISCOUNT = "
                            + finalAmount
            );

            if (finalAmount.compareTo(
                    BigDecimal.ZERO
            ) < 0) {

                finalAmount = BigDecimal.ZERO;
                System.out.println(
                        "FINAL AMOUNT BEFORE SAVE = "
                                + finalAmount
                );
            }
        }


        OrderEntity order =
                OrderEntity.builder()
                        .customer(customer)
                        .store(store)
                        .voucher(voucher)
                        .totalAmount(total)
                        .finalAmount(finalAmount)
                        .orderType(request.getOrderType())
                        .paymentStatus(PaymentStatus.Pending)
                        .orderStatus(OrderStatus.Pending)
                        .build();

        order = orderRepository.save(order);
        Integer earnedPoints =
                order.getFinalAmount()
                        .intValue() / 1000;

        Integer currentPoints =
                customer.getLoyaltyPoints() == null
                        ? 0
                        : customer.getLoyaltyPoints();

        Integer totalPoints =
                currentPoints + earnedPoints;

        customer.setLoyaltyPoints(totalPoints);

        if (totalPoints >= 500) {

            customer.setTier(
                    MembershipTier.Diamond
            );

        } else if (totalPoints >= 100) {

            customer.setTier(
                    MembershipTier.Gold
            );

        } else {

            customer.setTier(
                    MembershipTier.Silver
            );
        }

        customerRepository.save(customer);

        for (CartItemEntity item : cartItems) {

            OrderItemEntity orderItem =
                    OrderItemEntity.builder()
                            .id(
                                    new OrderItemId(
                                            order.getOrderId(),
                                            item.getProduct()
                                                    .getProductId()
                                    )
                            )
                            .order(order)
                            .product(item.getProduct())
                            .quantity(item.getQuantity())
                            .unitPrice(
                                    item.getProduct()
                                            .getBasePrice()
                            )
                            .subtotal(
                                    item.getProduct()
                                            .getBasePrice()
                                            .multiply(
                                                    BigDecimal.valueOf(
                                                            item.getQuantity()
                                                    )
                                            )
                            )
                            .build();
            StoreInventoryEntity inventory =
                    storeInventoryRepository
                            .findByStoreStoreIdAndProductProductId(
                                    store.getStoreId(),
                                    item.getProduct().getProductId()
                            )
                            .orElseThrow(
                                    () -> new RuntimeException(
                                            "Inventory not found"
                                    )
                            );

            inventory.setQuantity(
                    inventory.getQuantity()
                            - item.getQuantity()
            );
            orderItemRepository.save(orderItem);
        }

        cartItemRepository.deleteAll(cartItems);

        return OrderResponse.builder()
                .orderId(order.getOrderId())
                .totalAmount(order.getTotalAmount())
                .finalAmount(order.getFinalAmount())
                .paymentStatus(
                        order.getPaymentStatus().name()
                )
                .orderStatus(
                        order.getOrderStatus().name()
                )
                .build();

    }

    @Override
    public List<OrderHistoryResponse>
    getOrderHistory(Integer customerId) {

        return orderRepository
                .findByCustomerCustomerId(customerId)
                .stream()
                .map(order ->
                        OrderHistoryResponse.builder()
                                .orderId(order.getOrderId())
                                .totalAmount(
                                        order.getFinalAmount()
                                )
                                .orderStatus(
                                        order.getOrderStatus().name()
                                )
                                .paymentStatus(
                                        order.getPaymentStatus().name()
                                )
                                .build()
                )
                .toList();
    }
    @Override
    public OrderDetailResponse
    getOrderDetail(Long orderId) {

        OrderEntity order =
                orderRepository
                        .findById(orderId)
                        .orElseThrow();

        List<OrderItemEntity> items =
                orderItemRepository
                        .findByOrderOrderId(orderId);

        List<OrderDetailItemResponse> itemResponses =
                items.stream()
                        .map(item ->
                                OrderDetailItemResponse.builder()
                                        .productName(
                                                item.getProduct()
                                                        .getProductName()
                                        )
                                        .quantity(
                                                item.getQuantity()
                                        )
                                        .unitPrice(
                                                item.getUnitPrice()
                                        )
                                        .subtotal(
                                                item.getSubtotal()
                                        )
                                        .build()
                        )
                        .toList();

        return OrderDetailResponse.builder()
                .orderId(order.getOrderId())
                .totalAmount(order.getTotalAmount())
                .finalAmount(order.getFinalAmount())
                .paymentStatus(
                        order.getPaymentStatus().name()
                )
                .orderStatus(
                        order.getOrderStatus().name()
                )
                .items(itemResponses)
                .build();
    }
}