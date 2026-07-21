package com.plataformawebtthh.common.excepciones;

import com.plataformawebtthh.common.dto.ErrorResponse;
import com.plataformawebtthh.common.logging.TTHHLogger;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.authentication.BadCredentialsException; // Importación necesaria
import org.springframework.security.core.AuthenticationException; // Para otros errores de auth
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import jakarta.servlet.http.HttpServletRequest;

import java.util.stream.Collectors;

@RestControllerAdvice
public class GlobalExceptionHandler {

    private static final String TAG = "GLOBAL-EX";

    // 1. Errores de Validación (@Valid en DTOs)
    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ErrorResponse> handleValidation(MethodArgumentNotValidException ex) {
        String errores = ex.getBindingResult().getFieldErrors().stream()
                .map(error -> error.getField() + ": " + error.getDefaultMessage())
                .collect(Collectors.joining(", "));
        
        return buildResponse("Datos inválidos: " + errores, HttpStatus.BAD_REQUEST);
    }

    // 2. Recurso No Encontrado (404)
    @ExceptionHandler(ResourceNotFoundException.class)
    public ResponseEntity<ErrorResponse> handleNotFound(ResourceNotFoundException ex) {
        return buildResponse(ex.getMessage(), HttpStatus.NOT_FOUND);
    }

    // 3. Errores de Lógica de Negocio (Conflictos)
    @ExceptionHandler(BusinessException.class)
    public ResponseEntity<ErrorResponse> handleBusiness(BusinessException ex) {

        TTHHLogger.info(
                GlobalExceptionHandler.class,
                "Conflicto de negocio: " + ex.getMessage());

        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(
                        ErrorResponse.builder()
                                .codigo(HttpStatus.CONFLICT.value())
                                .mensaje(ex.getMessage())
                                .timestamp(System.currentTimeMillis())
                                .build());
    }

    // 4. NUEVO: Credenciales Incorrectas (401)
    // Esto evita el Error 500 cuando la contraseña no coincide
    @ExceptionHandler(BadCredentialsException.class)
    public ResponseEntity<ErrorResponse> handleBadCredentials(BadCredentialsException ex) {
        return buildResponse("Usuario o contraseña incorrectos.", HttpStatus.UNAUTHORIZED);
    }

    // 5. NUEVO: Otros errores de Autenticación (Bloqueos, cuenta expirada, etc.)
    @ExceptionHandler(AuthenticationException.class)
    public ResponseEntity<ErrorResponse> handleAuthentication(AuthenticationException ex) {
        return buildResponse("Error de autenticación: " + ex.getMessage(), HttpStatus.UNAUTHORIZED);
    }

    // 6. Integridad de Base de Datos
    @ExceptionHandler(DataIntegrityViolationException.class)
    public ResponseEntity<ErrorResponse> handleDataIntegrity(DataIntegrityViolationException ex) {
        TTHHLogger.error(GlobalExceptionHandler.class, "Error de integridad SQL", ex);
        return buildResponse("Error de consistencia en base de datos. Verifique duplicados o referencias.", HttpStatus.CONFLICT);
    }

    // 7. Seguridad: Acceso Denegado (403)
    @ExceptionHandler(AccessDeniedException.class)
    public ResponseEntity<ErrorResponse> handleAccessDenied(AccessDeniedException ex) {
        return buildResponse("No tiene permisos para realizar esta acción.", HttpStatus.FORBIDDEN);
    }

    // 8. Error General Inesperado (500)
    @ExceptionHandler(Exception.class)
    public ResponseEntity<ErrorResponse> handleAll(Exception ex, HttpServletRequest request) {
        TTHHLogger.error(GlobalExceptionHandler.class, "ERROR NO CONTROLADO en: " + request.getRequestURI(), ex);
        return buildResponse("Ocurrió un error inesperado en el sistema TTHH. Contacte al administrador.", HttpStatus.INTERNAL_SERVER_ERROR);
    }

    // Método de utilidad
    private ResponseEntity<ErrorResponse> buildResponse(String mensaje, HttpStatus status) {
        return new ResponseEntity<>(
                ErrorResponse.builder()
                        .mensaje(mensaje)
                        .codigo(status.value())
                        .timestamp(System.currentTimeMillis())
                        .build(),
                status
        );
    }
}