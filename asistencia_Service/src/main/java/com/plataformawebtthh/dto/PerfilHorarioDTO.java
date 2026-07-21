/**
 * 
 */
package com.plataformawebtthh.dto;

import java.util.ArrayList;
import java.util.List;

import jakarta.validation.constraints.NotEmpty;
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
public class PerfilHorarioDTO {
	// Identificadores de Contexto (Necesarios para la llave compuesta)
    private Integer idAscph;
    private Integer idSicom;
    private Integer idSisuc;
    
    @NotNull(message = "El nombre de la jornada es obligatorio")
    private String nombreJornada;
    private Boolean generaHorasExtra;
    private Boolean pagaNocturnidad;
    private Integer minutosMinimoExtra;
    
    // Colecciones
    @Builder.Default
    @NotEmpty(message = "Debe haber al menos un intervalo")
    private List<IntervaloDTO> intervalos = new ArrayList<>();
    @Builder.Default
    private List<DiaLaboralDTO> diasLaborales = new ArrayList<>();
}
