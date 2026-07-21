package com.plataformawebtthh.dto;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AusentismoDTO {
    
    private Long idRhaus;
    
    // Identificadores de Contexto
    @NotNull(message = "El ID de la compañía es obligatorio")
    private Integer idSicom;
    @NotNull(message = "El ID de la sucursal es obligatorio")
    private Integer idSisuc;
    
    @NotNull(message = "El empleado es obligatorio")
    private Integer idGecon;
    private String nombreEmpleado;
    private String identificacion;
    private LocalDate fechaIngreso;
    
    @NotNull(message = "El motivo del ausentismo es obligatorio")
    private Integer idRhmau;
    private String nombreMotivoAusentismo;
    
    @NotNull(message = "La fecha de inicio es obligatoria")
    private LocalDate fechaIniciRhaus;
    
    @NotNull(message = "La fecha de fin es obligatoria")
    private LocalDate fechaFinalRhaus;
    
    private LocalTime horaIniciRhaus;
    private LocalTime horaFinalRhaus;
    
    private String observacionRhaus;
    private String documentoRhaus;
    private String estadoRhaus; // 'PEN', 'APR', 'REC'
    private String descripcionEstado;
    private Boolean esDescontado;

    // Colección de detalles de afectación a nómina
    @Builder.Default
    private List<DetalleAusentismoDTO> detalles = new ArrayList<>();
}