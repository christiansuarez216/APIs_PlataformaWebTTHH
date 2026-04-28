package com.plataformawebtthh.common.seguridad;

import com.plataformawebtthh.common.logging.TTHHLogger;
import io.jsonwebtoken.ExpiredJwtException;
import io.jsonwebtoken.MalformedJwtException;
import io.jsonwebtoken.security.SignatureException;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.util.ArrayList;

@Component
@RequiredArgsConstructor
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    private final JwtUtils jwtUtils;

    @Override
    protected void doFilterInternal(
            @NonNull HttpServletRequest request,
            @NonNull HttpServletResponse response,
            @NonNull FilterChain filterChain
    ) throws ServletException, IOException {

        final String authHeader = request.getHeader("Authorization");
        final String jwt;
        final String username;

        // 1. Validación rápida del Header
        if (authHeader == null || !authHeader.startsWith("Bearer ")) {
            filterChain.doFilter(request, response);
            return;
        }

        try {
            jwt = authHeader.substring(7);
            username = jwtUtils.extractUsername(jwt);

            // 2. Si hay usuario y no está autenticado en el contexto actual
            if (username != null && SecurityContextHolder.getContext().getAuthentication() == null) {
                
                if (jwtUtils.isTokenValid(jwt, username)) {
                    // Extraemos claims adicionales (como ID_SICOM) si los necesitas
                    // Integer idSicom = jwtUtils.extractClaim(jwt, claims -> claims.get("idSicom", Integer.class));

                    UsernamePasswordAuthenticationToken authToken = new UsernamePasswordAuthenticationToken(
                            username,
                            null,
                            new ArrayList<>() // Aquí irían los roles/authorities del JWT
                    );

                    authToken.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                    
                    // 3. Establecemos la autenticación en el contexto de Spring Security
                    SecurityContextHolder.getContext().setAuthentication(authToken);
                    
                    TTHHLogger.debug(getClass(), "Usuario autenticado: " + username);
                }
            }
        } catch (ExpiredJwtException e) {
            TTHHLogger.error(getClass(), "Token expirado", e);
            sendErrorResponse(response, "El token de sesión ha expirado", HttpServletResponse.SC_UNAUTHORIZED);
            return;
        } catch (MalformedJwtException | SignatureException e) {
            TTHHLogger.error(getClass(), "Token inválido", e);
            sendErrorResponse(response, "Token de seguridad no válido", HttpServletResponse.SC_UNAUTHORIZED);
            return;
        } catch (Exception e) {
            TTHHLogger.error(getClass(), "Error en filtro JWT", e);
            sendErrorResponse(response, "Error al procesar la autenticación", HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            return;
        }

        filterChain.doFilter(request, response);
    }

    /**
     * Método auxiliar para enviar respuestas de error JSON cuando el filtro falla
     * (Ya que el GlobalExceptionHandler no captura errores de filtros automáticamente)
     */
    private void sendErrorResponse(HttpServletResponse response, String mensaje, int status) throws IOException {
        response.setStatus(status);
        response.setContentType("application/json");
        String json = String.format(
            "{\"mensaje\": \"%s\", \"codigo\": %d, \"timestamp\": %d}", 
            mensaje, status, System.currentTimeMillis()
        );
        response.getWriter().write(json);
    }
}