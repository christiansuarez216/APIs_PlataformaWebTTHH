package com.plataformawebtthh.dto.response;

import java.math.BigDecimal;
import java.sql.Date;
import java.time.LocalDate;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CuotaPrestamoResponse {

    private Long idNodpr;

    private Integer numeroCuota;

    private LocalDate fechaVencimiento;

    private BigDecimal valorCuota;

    private BigDecimal valorPagado;

    private BigDecimal saldo;

    private String estado;

    private String concepto;

    private LocalDate fechaPago;

    public CuotaPrestamoResponse(
            Long idNodpr,
            Integer numeroCuota,
            LocalDate fechaVencimiento,
            BigDecimal valorCuota,
            BigDecimal saldo,
            String estado,
            String concepto,
            LocalDate fechaPago,
            BigDecimal valorPagado) {

        this.idNodpr = idNodpr;
        this.numeroCuota = numeroCuota;
        this.fechaVencimiento = fechaVencimiento;
        this.valorCuota = valorCuota;
        this.saldo = saldo;
        this.estado = estado;
        this.concepto = concepto;
        this.fechaPago = fechaPago;
        this.valorPagado = valorPagado;
    }
}