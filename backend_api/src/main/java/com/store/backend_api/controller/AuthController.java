package com.store.backend_api.controller;

import com.store.backend_api.dto.auth.*;
import com.store.backend_api.service.auth.AuthService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService authService;

    @PostMapping("/register")
    public AuthResponse register(
            @Valid @RequestBody RegisterRequest request
    ) {
        return authService.register(request);
    }

    @PostMapping("/login")
    public AuthResponse login(
            @Valid @RequestBody LoginRequest request
    ) {
        return authService.login(request);
    }
    @PutMapping("/reset-password")
    public ResponseEntity<String> resetPassword(

            @Valid
            @RequestBody
            ResetPasswordRequest request

    ) {

        authService.resetPassword(request);

        return ResponseEntity.ok(
                "Password reset successfully"
        );

    }
}