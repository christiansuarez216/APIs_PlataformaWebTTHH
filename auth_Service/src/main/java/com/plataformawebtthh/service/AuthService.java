/**
 * 
 */
package com.plataformawebtthh.service;

import com.plataformawebtthh.dto.*;
import com.plataformawebtthh.model.*;
import com.plataformawebtthh.repository.EmpleadoRepository;
import com.plataformawebtthh.repository.UserRepository;
import com.plataformawebtthh.security.JwtService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class AuthService {

	private final EmpleadoRepository empleadoRepository;
    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;
    private final AuthenticationManager authenticationManager;

    public AuthResponse register(RegisterRequest request) {
        // Buscamos al empleado por su identificacion
        var empleado = empleadoRepository.findByIdentificacion(request.getIdentificacionEmpleado())
                .orElseThrow(() -> new RuntimeException("No existe un empleado con esa identificación"));

        // Validamos que no tenga ya un usuario
        if (userRepository.existsByEmpleado(empleado)) {
            throw new RuntimeException("El empleado ya posee credenciales de acceso");
        }

        // Crear el nuevo usuario
        var user = User.builder()
                .username(request.getUsername())
                .password(passwordEncoder.encode(request.getPassword()))
                .role(request.getRole())
                .requiereCambioPassword(true)
                .empleado(empleado)
                .build();

        userRepository.save(user);
        return generateAuthResponse(user);
    }

    public AuthResponse authenticate(AuthRequest request) {
        authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(request.username(), request.password())
        );
        var user = userRepository.findByUsername(request.username()).orElseThrow();
        return generateAuthResponse(user);
    }

    private AuthResponse generateAuthResponse(User user) {
        Map<String, Object> extraClaims = new HashMap<>();
        extraClaims.put("role", user.getRole().name());
        var jwtToken = jwtService.generateToken(extraClaims, user);
        return new AuthResponse(jwtToken, user.getUsername(), user.getRole().name(), user.isRequiereCambioPassword());
    }
}