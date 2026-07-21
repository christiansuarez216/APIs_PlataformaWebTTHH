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
public class ComprobanteDetalleResponse {

    private Long idCodco;

    private Long idCopcu;

    private String codigoCuenta;

    private String nombreCuenta;

    private BigDecimal debe;

    private BigDecimal haber;

    private String referencia;
}
