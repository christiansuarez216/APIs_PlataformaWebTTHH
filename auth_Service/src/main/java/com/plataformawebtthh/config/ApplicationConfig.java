package com.plataformawebtthh.config;

import com.plataformawebtthh.common.excepciones.ResourceNotFoundException;
import com.plataformawebtthh.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.AuthenticationProvider;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
@RequiredArgsConstructor 
public class ApplicationConfig {

    private final UserRepository userRepository;

    /**
     * Define cómo Spring Security busca a los usuarios.
     * UNIFICACIÓN: Usamos findActiveByUsername para garantizar que solo 
     * entren usuarios con fechaHasta = 2999.
     */
    @Bean
    public UserDetailsService userDetailsService() {
        return username -> userRepository.findActiveByUsername(username)
                .orElseThrow(() -> new ResourceNotFoundException("Usuario", username));
    }

    /**
     * Proveedor de autenticación que conecta el servicio de usuarios 
     * con el codificador de contraseñas.
     */
    @Bean
    public AuthenticationProvider authenticationProvider() {
        DaoAuthenticationProvider authProvider = new DaoAuthenticationProvider(userDetailsService());
        authProvider.setPasswordEncoder(passwordEncoder());
        return authProvider;
    }

    /**
     * Manejador de autenticación global para los controladores.
     */
    @Bean
    public AuthenticationManager authenticationManager(AuthenticationConfiguration config) throws Exception {
        return config.getAuthenticationManager();
    }

    /**
     * Estándar de encriptación para las contraseñas del TTHH.
     */
    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
}