package com.plataformawebtthh.dto.response;

import java.math.BigDecimal;

import lombok.*;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ResultadoLiquidacionPrestamoResponse {

    private BigDecimal valorLiquidacionOriginal;

    private BigDecimal valorDescuentoPrestamos;

    private BigDecimal valorLiquidacionFinal;

    private BigDecimal saldoPrestamosPendiente;

}