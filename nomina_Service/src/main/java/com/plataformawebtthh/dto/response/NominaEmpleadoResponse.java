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
@AllArgsConstructor
@NoArgsConstructor
@Builder
@Data
public class NominaEmpleadoResponse {

    private Long idNodre;

    private Integer idGecon;

    private String identificacion;

    private String nombreCompleto;

    private BigDecimal ingresos;

    private BigDecimal egresos;

    private BigDecimal neto;

    private BigDecimal aporteIess;

    private BigDecimal impuestoRenta;

    private BigDecimal provisiones;

    private BigDecimal horasExtras;

    private BigDecimal horasAtraso;
}