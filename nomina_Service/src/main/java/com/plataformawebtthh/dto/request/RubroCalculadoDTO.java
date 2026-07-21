/**
 * 
 */
package com.plataformawebtthh.dto.request;

import java.math.BigDecimal;

import com.plataformawebtthh.common.modelos.jpa.NoRubro;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class RubroCalculadoDTO {

	private Integer idRubro;

    private String codigo;

    private String nombre;

    private String tipoMovimiento;

    private BigDecimal cantidad;

    private BigDecimal valorUnitario;

    private BigDecimal valorTotal;
    
    private Boolean aplicaIess;

    private Boolean aplicaRenta;

    private Boolean esProvision;

}
