/**
 * 
 */
package com.plataformawebtthh.dto.response;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.Date;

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
@AllArgsConstructor
@NoArgsConstructor
@Builder
@Data
public class CorridaNominaResponse {

    private Long idNocro;

    private Integer idSicom;

    private Date fechaInicio;

    private Date fechaFin;

    private Integer cantidadEmpleados;

    private BigDecimal ingresos;

    private BigDecimal egresos;

    private BigDecimal neto;

    private String estado;

    private String estadoContable;

    private Long idComprobante;
    
    private String periodo;

    private Boolean contabilizado;

    private String usuarioCreacion;

    private Timestamp fechaCreacion;
}