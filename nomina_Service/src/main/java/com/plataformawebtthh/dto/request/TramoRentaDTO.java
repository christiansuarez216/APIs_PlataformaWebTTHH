/**
 * 
 */
package com.plataformawebtthh.dto.request;

import java.math.BigDecimal;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TramoRentaDTO {

    private BigDecimal fraccionBasica;

    private BigDecimal excesoHasta;

    private BigDecimal impuestoFraccion;

    private BigDecimal porcentajeExcedente;
}
