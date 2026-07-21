/**
 * 
 */
package com.plataformawebtthh.dto.request;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

import com.plataformawebtthh.common.modelos.jpa.GeContacto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ResultadoEmpleadoNominaDTO {

    private GeContacto empleado;

    private List<RubroCalculadoDTO> rubros;

    private BigDecimal totalIngresos;

    private BigDecimal totalEgresos;

    private BigDecimal totalNeto;

    // ============================
    // IESS
    // ============================

    private BigDecimal baseIess;

    private BigDecimal aporteIess;

    // ============================
    // RENTA
    // ============================

    private BigDecimal baseRenta;

    private BigDecimal impuestoRenta;

    // ============================
    // PROVISIONES
    // ============================

    private BigDecimal provisiones;

    private BigDecimal fondoReserva;

    private BigDecimal decimoTercero;

    private BigDecimal decimoCuarto;

    // ============================
    // CONTROL OPERATIVO
    // ============================

    private BigDecimal horasExtras;

    private BigDecimal horasAtraso;

    private BigDecimal diasLaborados;
    
    public BigDecimal getTotalProvisiones() {

        return Optional.ofNullable(
                fondoReserva)
                .orElse(BigDecimal.ZERO)

                .add(Optional.ofNullable(
                        decimoTercero)
                        .orElse(BigDecimal.ZERO))

                .add(Optional.ofNullable(
                        decimoCuarto)
                        .orElse(BigDecimal.ZERO));
    }

}