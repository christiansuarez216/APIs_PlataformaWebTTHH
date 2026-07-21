/**
 * 
 */
package com.plataformawebtthh.dto;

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
public class DiaLaboralDTO {
	private Integer idAsddp;
    
    // Relación con el día de la semana
    private Integer idGedse; 
    private String nombreDia; // Ej: "Lunes"
    
    // Configuración
    private Boolean esLaboral;
    private Boolean aplicaRecargoNocturno;
}
