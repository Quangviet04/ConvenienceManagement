package com.store.backend_api.service.manager;

import com.store.backend_api.dto.manager.ManagerDashboardResponse;
import com.store.backend_api.repository.OrderRepository;
import com.store.backend_api.repository.ProductRepository;
import com.store.backend_api.repository.StaffRepository;
import com.store.backend_api.repository.StoreRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class ManagerDashboardServiceImpl
        implements ManagerDashboardService {

    private final OrderRepository orderRepository;

    private final ProductRepository productRepository;

    private final StaffRepository staffRepository;

    private final StoreRepository storeRepository;

    @Override
    public ManagerDashboardResponse getDashboard() {

        return ManagerDashboardResponse.builder()

                .totalRevenue(
                        orderRepository.getTotalRevenue()
                )

                .totalOrders(
                        orderRepository.getTotalOrders()
                )

                .totalProducts(
                        productRepository.getTotalProducts()
                )

                .totalStaff(
                        staffRepository.getTotalStaff()
                )

                .totalStores(
                        storeRepository.getTotalStores()
                )

                .build();

    }

}