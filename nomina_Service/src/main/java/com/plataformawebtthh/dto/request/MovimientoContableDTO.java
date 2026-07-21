/**
 * 
 */
package com.plataformawebtthh.dto.request;

import java.math.BigDecimal;

import lombok.AllArgsConstructor;
import lombok.Builder;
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
public class MovimientoContableDTO {

    private Long idCuenta;

    private Long idCentroCosto;

    private BigDecimal debe;

    private BigDecimal haber;
}
