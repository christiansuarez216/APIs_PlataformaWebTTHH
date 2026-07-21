/**
 * 
 */
package com.plataformawebtthh.dto.response;

import java.math.BigDecimal;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * 
 */
@Getter
@Setter
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class IndicadoresNominaResponse {

    private Integer empleadosProcesados;

    private BigDecimal ingresosTotales;

    private BigDecimal egresosTotales;

    private BigDecimal netoPagado;

    private BigDecimal provisiones;

    private BigDecimal horasExtras;

    private BigDecimal horasAtraso;

    private String periodo;
    
    private int anio;
}
