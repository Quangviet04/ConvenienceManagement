package com.store.backend_api.service.manager;

import com.store.backend_api.dto.manager.ManagerStaffResponse;
import com.store.backend_api.dto.manager.ManagerStoreResponse;
import com.store.backend_api.dto.manager.UpdateStaffRequest;
import com.store.backend_api.entity.StaffEntity;
import com.store.backend_api.entity.StoreEntity;
import com.store.backend_api.entity.UserEntity;
import com.store.backend_api.entity.enums.UserStatus;
import com.store.backend_api.repository.StaffRepository;
import com.store.backend_api.repository.StoreRepository;
import com.store.backend_api.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ManagerStaffServiceImpl implements ManagerStaffService {

    private final StaffRepository staffRepository;
    private final StoreRepository storeRepository;
    private  final UserRepository userRepository;

    @Override
    public List<ManagerStaffResponse> getAllStaff() {

        return staffRepository.findAll()
                .stream()
                .map(this::mapToResponse)
                .toList();

    }

    @Override
    public List<ManagerStaffResponse> searchStaff(
            String keyword
    ) {

        return staffRepository.searchStaff(keyword)
                .stream()
                .map(this::mapToResponse)
                .toList();

    }

    @Override
    public List<ManagerStaffResponse> filterByStore(
            Integer storeId
    ) {

        return staffRepository.findByStoreStoreId(storeId)
                .stream()
                .map(this::mapToResponse)
                .toList();

    }

    private ManagerStaffResponse mapToResponse(
            StaffEntity staff
    ) {

        return ManagerStaffResponse.builder()
                .staffId(staff.getStaffId())
                .fullName(staff.getUser().getFullName())
                .phoneNumber(staff.getUser().getPhoneNumber())
                .position(staff.getPosition())
                .storeId(staff.getStore().getStoreId())
                .storeName(staff.getStore().getStoreName())
                .status(staff.getUser().getStatus())
                .build();

    }
    @Override
    public ManagerStaffResponse updateStaff(
            Long staffId,
            UpdateStaffRequest request
    ) {

        StaffEntity staff = staffRepository
                .findById(staffId)
                .orElseThrow(() ->
                        new RuntimeException("Staff not found"));

        StoreEntity store = storeRepository
                .findById(request.getStoreId())
                .orElseThrow(() ->
                        new RuntimeException("Store not found"));

        staff.setStore(store);

        staff.setPosition(request.getPosition());

        staff = staffRepository.save(staff);

        return mapToResponse(staff);

    }
    @Override
    public ManagerStaffResponse updateStatus(

            Long staffId,

            UserStatus status

    ) {

        StaffEntity staff = staffRepository
                .findById(staffId)
                .orElseThrow(() ->
                        new RuntimeException("Staff not found"));

        staff.getUser().setStatus(status);

        userRepository.save(staff.getUser());

        return mapToResponse(staff);
    }
    @Override
    public List<ManagerStoreResponse> getAllStores() {

        return storeRepository.findAll()
                .stream()
                .map(store -> ManagerStoreResponse.builder()
                        .storeId(store.getStoreId())
                        .storeName(store.getStoreName())
                        .build())
                .toList();

    }

}