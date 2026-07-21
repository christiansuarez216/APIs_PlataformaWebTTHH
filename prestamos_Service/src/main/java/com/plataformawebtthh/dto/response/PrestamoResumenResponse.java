package com.plataformawebtthh.dto.response;

import java.math.BigDecimal;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PrestamoResumenResponse {

    private Long idNocpr;

    private Integer totalCuotas;

    private Integer cuotasPagadas;

    private Integer cuotasPendientes;

    private BigDecimal valorPrestamo;

    private BigDecimal valorPagado;

    private BigDecimal saldoPendiente;
}