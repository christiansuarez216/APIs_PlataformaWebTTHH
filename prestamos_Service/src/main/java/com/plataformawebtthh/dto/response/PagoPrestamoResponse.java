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
public class PagoPrestamoResponse {

    private Long idNoppr;

    private LocalDate fechaPago;

    private BigDecimal valorPago;

    private String observacion;

    private String usuarioRegistro;
}