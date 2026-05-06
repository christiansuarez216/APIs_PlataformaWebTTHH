/**
 * 
 */
package com.plataformawebtthh.common.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;

/**
 * Estructura única para todos los combos y listas desplegables en el front-end.
 */
@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class CatalogoDto implements Serializable {

    private Integer id;      // Mapea a cualquier 'id_...' de tus tablas
    private String nombre;   // Mapea a cualquier 'nombre_...'
    private String codigo;   // Mapea a campos como 'codigo_rhtem' o 'abreviatura'
    private Boolean activo;  // Mapea al campo booleano de estado (activo_..., estado_...)

}
