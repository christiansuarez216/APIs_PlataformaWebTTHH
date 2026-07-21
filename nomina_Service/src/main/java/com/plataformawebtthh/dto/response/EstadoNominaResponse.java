/**
 * 
 */
package com.plataformawebtthh.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * 
 */
@Getter
@Setter
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class EstadoNominaResponse {

    private Long idNocro;

    private String estado;

    private String estadoContable;

    private Boolean contabilizado;
}
