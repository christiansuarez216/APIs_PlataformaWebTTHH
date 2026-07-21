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
public class RentaResponse {

    private Integer idGecon;

    private Integer anio;

    private BigDecimal ingresoGravado;

    private BigDecimal aporteIess;

    private BigDecimal baseImponible;

    private BigDecimal impuestoRetenido;
}
