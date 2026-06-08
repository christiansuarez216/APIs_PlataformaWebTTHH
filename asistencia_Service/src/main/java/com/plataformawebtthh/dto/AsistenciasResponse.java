/**
 * 
 */
package com.plataformawebtthh.dto;

import java.time.LocalDate;
import java.time.LocalTime;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AsistenciasResponse {
	private String idAsistencia; // Combina el ID de tu llave compuesta
    private LocalDate fecha;
    private LocalTime hora;
    private String nombreEstructura; // Nombre de la sucursal o área
    private String nombreEmpleado;   // Nombre del contacto
    private String ipMarcaAsasi;
    private Integer idAsTas;
    private String tipoAsistencias;
    private Integer idAscph;
    private String cabPerfilHorario;
}
