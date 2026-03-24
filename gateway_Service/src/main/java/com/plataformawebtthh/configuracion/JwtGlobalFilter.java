package com.plataformawebtthh.configuracion;

import org.springframework.cloud.gateway.filter.GatewayFilterChain;
import org.springframework.cloud.gateway.filter.GlobalFilter;
import org.springframework.core.Ordered;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.web.server.ServerWebExchange;
import reactor.core.publisher.Mono;

import java.util.List;

@Component
public class JwtGlobalFilter implements GlobalFilter, Ordered {

    @Override
    public Mono<Void> filter(ServerWebExchange exchange, GatewayFilterChain chain) {
        // Usamos getPath() directamente del request para mayor precision
        String path = exchange.getRequest().getURI().getPath();

        // 1. LA EXCEPCION: Omitir validacion para el microservicio de Auth
        // Si la ruta contiene /api/v1/auth, permitimos el paso sin buscar token
        if (path.contains("/api/v1/auth") || path.contains("/api/v1/usuarios/forgotPassword")) {
            return chain.filter(exchange);
        }

        // 2. LA SEGURIDAD: Para todas las demas rutas (ej: /empleados/**)
        // Buscamos el encabezado "Authorization"
        List<String> authHeaders = exchange.getRequest().getHeaders().get("Authorization");

        if (authHeaders == null || authHeaders.isEmpty()) {
            // Si no hay token, devolvemos 401 Unauthorized
            return onError(exchange, HttpStatus.UNAUTHORIZED);
        }

        // 3. VALIDACION DEL FORMATO: Debe empezar con "Bearer "
        String authHeader = authHeaders.get(0);
        if (!authHeader.startsWith("Bearer ")) {
            return onError(exchange, HttpStatus.UNAUTHORIZED);
        }

        // Si el token existe y el formato es correcto, el Gateway lo deja pasar
        // al microservicio correspondiente (EMPLEADO-SERVICE, etc.)
        return chain.filter(exchange);
    }

    private Mono<Void> onError(ServerWebExchange exchange, HttpStatus status) {
        exchange.getResponse().setStatusCode(status);
        return exchange.getResponse().setComplete();
    }

    @Override
    public int getOrder() {
        // Mantenemos prioridad alta para que sea lo primero que se ejecute
        return -1; 
    }
}