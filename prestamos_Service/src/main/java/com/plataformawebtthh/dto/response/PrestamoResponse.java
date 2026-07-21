/**
 * 
 */
package com.plataformawebtthh.dto.response;

import java.math.BigDecimal;
import java.time.LocalDate;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PrestamoResponse {

    private Long idNocpr;

    private Integer idGecon;

    private String identificacion;

    private String nombreEmpleado;

    private BigDecimal valorPrestamo;

    private BigDecimal saldoPendiente;

    private Integer numeroCuotas;

    private String estado;
    
    private LocalDate fechaPrestamo;
    
    private String estadoAprobacion;

    public PrestamoResponse(
            Long idNocpr,
            Integer idGecon,
            String identificacion,
            BigDecimal valorPrestamo,
            BigDecimal saldoPendiente,
            Integer numeroCuotas,
            String nombreEmpleado,
            String estado,
            LocalDate fechaPrestamo,
            String estadoAprobacion) {

        this.idNocpr = idNocpr;
        this.idGecon = idGecon;
        this.identificacion = identificacion;
        this.nombreEmpleado = nombreEmpleado;
        this.valorPrestamo = valorPrestamo;
        this.saldoPendiente = saldoPendiente;
        this.numeroCuotas = numeroCuotas;
        this.estado = estado;
        this.fechaPrestamo = fechaPrestamo;
        this.estadoAprobacion = estadoAprobacion;
    }
}