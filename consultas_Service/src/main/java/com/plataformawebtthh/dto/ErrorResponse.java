/**
 * 
 */
package com.plataformawebtthh.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@AllArgsConstructor
@Builder
public class ErrorResponse {
    private String mensaje;
    private int codigo;
    private long timestamp;
}
