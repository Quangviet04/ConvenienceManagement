package com.store.backend_api.service.manager;

import com.store.backend_api.dto.manager.ManagerStaffResponse;
import com.store.backend_api.dto.manager.ManagerStoreResponse;
import com.store.backend_api.dto.manager.UpdateStaffRequest;
import com.store.backend_api.entity.enums.UserStatus;

import java.util.List;

public interface ManagerStaffService {

    List<ManagerStaffResponse> getAllStaff();

    List<ManagerStaffResponse> searchStaff(
            String keyword
    );

    List<ManagerStaffResponse> filterByStore(
            Integer storeId
    );
    ManagerStaffResponse updateStaff(
            Long staffId,
            UpdateStaffRequest request
    );
    ManagerStaffResponse updateStatus(
            Long staffId,
            UserStatus status
    );
    List<ManagerStoreResponse> getAllStores();

}