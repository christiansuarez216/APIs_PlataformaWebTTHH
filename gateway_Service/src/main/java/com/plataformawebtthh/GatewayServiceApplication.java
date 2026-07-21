package com.plataformawebtthh;

import java.util.Arrays;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;
import org.springframework.cloud.gateway.route.RouteLocator;
import org.springframework.cloud.gateway.route.builder.RouteLocatorBuilder;
import org.springframework.context.annotation.Bean;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.reactive.CorsWebFilter;
import org.springframework.web.cors.reactive.UrlBasedCorsConfigurationSource;

@SpringBootApplication
@EnableDiscoveryClient
public class GatewayServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(GatewayServiceApplication.class, args);
    }

    @Bean
    public RouteLocator customRouteLocator(RouteLocatorBuilder builder) {
        return builder.routes()
                .route("auth-service-route", r -> r.path("/api/v1/auth/**")
                        .uri("lb://AUTH-SERVICE"))
                
                .route("user-service-route", r -> r.path("/api/v1/usuarios/**")
                        .uri("lb://USER-SERVICE"))
                
                .route("empleado-service-route", r -> r.path("/api/v1/empleados/**")
                        .uri("lb://EMPLEADO-SERVICE"))
                
                .route("consultas-service-route", r -> r.path("/api/v1/consultas/**")
                        .uri("lb://CONSULTAS-SERVICE"))
                
                .route("asistencia-service-route", r -> r.path("/api/v1/asistencias/**")
                        .uri("lb://ASISTENCIA-SERVICE"))
                
                .route("archivos-service-route", r -> r.path("/api/v1/archivos/**")
                        .uri("lb://ARCHIVOS-SERVICE"))
                
                .route("prestamos-service-route", r -> r.path("/api/v1/prestamos/**")
                        .uri("lb://PRESTAMOS-SERVICE"))
                
                .route("nomina-service-route", r -> r.path("/api/v1/nomina/**")
                        .uri("lb://NOMINA-SERVICE"))
                
                .build();
    }
    
    @Bean
    public CorsWebFilter corsWebFilter() {
        CorsConfiguration corsConfig = new CorsConfiguration();
        
        //corsConfig.setAllowedOrigins(Arrays.asList("https://plataformawebtthh.dev.localhost:7239")); 
        corsConfig.setAllowedOrigins(Arrays.asList("https://localhost:5000","http://localhost:5000","https://localhost:5001")); 
        corsConfig.setMaxAge(3600L);
        
        // 2. Permitir todos los metodos necesarios
        corsConfig.setAllowedMethods(Arrays.asList("GET", "POST", "PUT", "DELETE", "OPTIONS"));
        
        // 3. Permitir las cabeceras que Blazor envia
        corsConfig.setAllowedHeaders(Arrays.asList("Authorization", "Content-Type", "Accept", "X-Company-Id"));
        
        // 4. Permitir credenciales (Tokens/Cookies)
        corsConfig.setAllowCredentials(true);
        
        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        // Aplicar a todas las rutas que pasan por el Gateway
        source.registerCorsConfiguration("/**", corsConfig);
        
        return new CorsWebFilter(source);
    }
}