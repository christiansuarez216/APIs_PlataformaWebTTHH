/**
 * 
 */
package com.plataformawebtthh.excepciones;

import java.util.HashMap;
import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import com.plataformawebtthh.dto.ErrorResponse;

@RestControllerAdvice
public class GlobalExceptionHandler {

    // 1. Manejar errores de validacion (ej: @NotBlank, @Size)
    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ErrorResponse> handleValidationErrors(MethodArgumentNotValidException ex) {
        String errorMsg = ex.getBindingResult().getFieldErrors().get(0).getDefaultMessage();
        
        return buildResponse(errorMsg, HttpStatus.BAD_REQUEST);
    }

    // 2. Manejar excepciones personalizadas o de logica de negocio
    @ExceptionHandler(RuntimeException.class)
    public ResponseEntity<ErrorResponse> handleRuntimeExceptions(RuntimeException ex) {
        return buildResponse(ex.getMessage(), HttpStatus.BAD_GATEWAY); 
    }

    // 3. Manejar cualquier otro error inesperado (el "catch-all")
    @ExceptionHandler(Exception.class)
    public ResponseEntity<ErrorResponse> handleGlobalExceptions(Exception ex) {
        return buildResponse("Ocurrió un error inesperado en el servidor", HttpStatus.INTERNAL_SERVER_ERROR);
    }

    private ResponseEntity<ErrorResponse> buildResponse(String mensaje, HttpStatus status) {
        ErrorResponse error = ErrorResponse.builder()
                .mensaje(mensaje)
                .codigo(status.value())
                .timestamp(System.currentTimeMillis())
                .build();
        return new ResponseEntity<>(error, status);
    }
    
    @ExceptionHandler(AccessDeniedException.class)
    public ResponseEntity<Map<String, Object>> handleAccessDenied(AccessDeniedException ex) {
        Map<String, Object> map = new HashMap<>();
        map.put("mensaje", "No tienes permisos suficientes para realizar esta acción.");
        map.put("codigo", HttpStatus.FORBIDDEN.value()); // 403
        map.put("timestamp", System.currentTimeMillis());
        
        return new ResponseEntity<>(map, HttpStatus.FORBIDDEN);
    }
}