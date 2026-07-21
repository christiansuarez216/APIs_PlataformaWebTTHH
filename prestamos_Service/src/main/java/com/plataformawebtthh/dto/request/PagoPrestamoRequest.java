package com.plataformawebtthh.dto.request;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Date;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PagoPrestamoRequest {

    private Long idNodpr;

    private Integer idSicom;

    private Integer idSisuc;

    private BigDecimal valorPago;

    private LocalDate fechaPago;

    private String observacion;

    private String username;
}
