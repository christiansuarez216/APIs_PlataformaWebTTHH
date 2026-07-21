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

@Getter
@Setter
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NominaEmpleadoDetalleResponse {

    private Long idNodrr;

    private Integer idNorub;

    private String rubro;

    private String tipoMovimiento;

    private BigDecimal cantidad;

    private BigDecimal valorUnitario;

    private BigDecimal valor;

    private String observacion;
}
