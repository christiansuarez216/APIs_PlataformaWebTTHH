package com.plataformawebtthh.common.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class ApiResponse<T> {
    private String mensaje;
    private T data;
    private long timestamp;

    // Método rápido para respuestas exitosas
    public static <T> ApiResponse<T> success(T data, String mensaje) {
        return ApiResponse.<T>builder()
                .mensaje(mensaje)
                .data(data)
                .timestamp(System.currentTimeMillis())
                .build();
    }
}