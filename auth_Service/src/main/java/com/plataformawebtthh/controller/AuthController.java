/**
 * 
 */
package com.plataformawebtthh.controller;

import com.plataformawebtthh.dto.*;
import com.plataformawebtthh.service.AuthService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/auth")
@RequiredArgsConstructor
public class AuthController {

    private final AuthService service;

    @PostMapping("/register")
    // Permitimos que ADMIN y personal de TTHH registren nuevos usuarios
    @PreAuthorize("hasAnyRole('ADMIN', 'JEFE_TTHH', 'EMPLEADO_TTHH')")
	public ResponseEntity<AuthResponse> register(@RequestBody RegisterRequest request) {
	    return ResponseEntity.ok(service.register(request));
	}

    @PostMapping("/login")
    public ResponseEntity<AuthResponse> authenticate(@RequestBody AuthRequest request) {
        return ResponseEntity.ok(service.authenticate(request));
    }
}