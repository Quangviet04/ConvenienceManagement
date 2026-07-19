package com.store.backend_api.service.auth;

import com.store.backend_api.dto.auth.*;
import com.store.backend_api.entity.CustomerEntity;
import com.store.backend_api.entity.UserEntity;
import com.store.backend_api.entity.enums.MembershipTier;
import com.store.backend_api.entity.enums.Role;
import com.store.backend_api.entity.enums.UserStatus;
import com.store.backend_api.repository.CustomerRepository;
import com.store.backend_api.repository.StaffRepository;
import com.store.backend_api.repository.StoreRepository;
import com.store.backend_api.repository.UserRepository;
import com.store.backend_api.security.JwtService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class AuthService {

    private final UserRepository userRepository;
    private final CustomerRepository customerRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;
    private final StaffRepository staffRepository;
    private final StoreRepository storeRepository;

    public AuthResponse register(RegisterRequest request) {

        if (userRepository.existsByPhoneNumber(request.getPhoneNumber())) {
            throw new RuntimeException("Phone number already exists");
        }

        UserEntity user = UserEntity.builder()
                .phoneNumber(request.getPhoneNumber())
                .passwordHash(passwordEncoder.encode(request.getPassword()))
                .fullName(request.getFullName())
                .role(Role.Customer)
                .status(UserStatus.Active)
                .build();

        user = userRepository.save(user);

        CustomerEntity customer = CustomerEntity.builder()
                .user(user)
                .loyaltyPoints(0)
                .tier(MembershipTier.Silver)
                .build();

        customerRepository.save(customer);

        String token = jwtService.generateToken(user.getPhoneNumber());

        return AuthResponse.builder()
                .accessToken(token)
                .fullName(user.getFullName())
                .role(user.getRole().name())
                .build();
    }

    public AuthResponse login(LoginRequest request) {

        UserEntity user = userRepository
                .findByPhoneNumber(request.getPhoneNumber())
                .orElseThrow(() -> new RuntimeException("User not found"));

        if (!passwordEncoder.matches(
                request.getPassword(),
                user.getPasswordHash()
        )) {
            throw new RuntimeException("Invalid password");
        }

        String token = jwtService.generateToken(user.getPhoneNumber());

        Integer customerId = null;
        Long staffId = null;
        Integer storeId = null;
        if (user.getRole() == Role.Customer) {

            CustomerEntity customer =
                    customerRepository
                            .findById(user.getUserId())
                            .orElseThrow();

            customerId = customer.getCustomerId();

        }

        if (user.getRole() == Role.Staff) {

            var staff =
                    staffRepository
                            .findById(user.getUserId().longValue())
                            .orElseThrow();

            staffId = staff.getStaffId();

            if (staff.getStore() != null) {
                storeId = staff.getStore().getStoreId();
            }

        }


        return AuthResponse.builder()
                .accessToken(token)
                .fullName(user.getFullName())
                .role(user.getRole().name())
                .customerId(customerId)
                .staffId(staffId)
                .storeId(storeId)
                .build();
    }
    public void resetPassword(
            ResetPasswordRequest request
    ) {

        UserEntity user = userRepository

                .findByPhoneNumber(
                        request.getPhoneNumber()
                )

                .orElseThrow(

                        () -> new RuntimeException(
                                "Phone number not found"
                        )

                );

        user.setPasswordHash(

                passwordEncoder.encode(
                        request.getNewPassword()
                )

        );

        userRepository.save(user);

    }
}