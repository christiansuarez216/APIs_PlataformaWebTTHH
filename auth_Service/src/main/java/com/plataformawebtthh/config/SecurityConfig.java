package com.plataformawebtthh.config;

import com.plataformawebtthh.common.seguridad.JwtAuthenticationFilter;
import com.plataformawebtthh.common.seguridad.SecurityTemplate;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationProvider;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
@EnableWebSecurity
@RequiredArgsConstructor
public class SecurityConfig {

    private final JwtAuthenticationFilter jwtAuthFilter;
    private final AuthenticationProvider authenticationProvider;

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        // Aplicamos la base del Core (Stateless, No CSRF, JWT Filter)
        SecurityTemplate.applyTthhDefaults(http, jwtAuthFilter);

        http.authorizeHttpRequests(auth -> auth
            // Rutas públicas de autenticación
        	.requestMatchers("/api/v1/auth/**").permitAll()
            .requestMatchers("/api/v1/auth/register").hasAnyRole("ADMIN", "JEFE_TTHH", "EMPLEADO_TTHH")
            .anyRequest().authenticated()
        )
        .authenticationProvider(authenticationProvider); 

        return http.build();
    }
}