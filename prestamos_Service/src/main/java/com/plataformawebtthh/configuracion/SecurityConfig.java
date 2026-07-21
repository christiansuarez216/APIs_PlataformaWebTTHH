/**
 * 
 */
package com.plataformawebtthh.configuracion;

import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

import com.plataformawebtthh.common.seguridad.JwtAuthenticationFilter;
import com.plataformawebtthh.common.seguridad.SecurityTemplate;

@Configuration
@EnableWebSecurity
@RequiredArgsConstructor
public class SecurityConfig {

    private final JwtAuthenticationFilter jwtAuthFilter;

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {

    	// Usamos los valores por defecto del Core (Stateless, No CSRF)
        SecurityTemplate.applyTthhDefaults(http, jwtAuthFilter);

        http.authorizeHttpRequests(auth -> auth
        		.requestMatchers("/api/v1/prestamos/**").permitAll() 
            .anyRequest().authenticated()
        );

        return http.build();
    }
}