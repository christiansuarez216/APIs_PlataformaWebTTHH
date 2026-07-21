package com.plataformawebtthh.dto.request;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class PrestamoRequest {

    private Long idNocpr;

    private Integer idSicom;
    private Integer idSisuc;

    private String username;

    private LocalDateTime fechaDesde;
    private LocalDateTime fechaHasta;

    private Integer idGecon;

    private String identificacionEmpleado;
    private String nombreEmpleado;

    private Integer idNorub;
    private String nombreRubro;

    private LocalDate fechaPrestamo;

    private BigDecimal valorPrestamo;

    private Integer numeroCuotas;

    private BigDecimal valorCuota;

    private BigDecimal saldoPendiente;

    private String observacion;

    private String estado;

    private String usuarioCreacion;
    private LocalDateTime fechaCreacion;

    private String usuarioModificacion;
    private LocalDateTime fechaModificacion;
}