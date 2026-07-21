/**
 * 
 */
package com.plataformawebtthh.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class IntervaloDTO {
	// Identificador para edición
    private Integer idAsdhp; 
    
    // Datos de tiempo
    private String horaInicia; // Recibiremos string desde el input="time"
    private String horaFinal;
    
    // Datos de configuración
    private Integer idCabPerfilHora;
    private Integer idTipoHora; // FK
    private String nombreTipoHora; // Para mostrar en la tabla (opcional)
    private Integer prioridad;
    private Boolean esMandatorio; // Mapeo de tu lógica
}
