/**
 * 
 */
package com.plataformawebtthh.dto.request;

import java.math.BigDecimal;
import java.util.List;

import com.plataformawebtthh.common.modelos.jpa.AsDetResuAsi;
import com.plataformawebtthh.common.modelos.jpa.GeContacto;
import com.plataformawebtthh.common.modelos.jpa.NoCabRubrFijo;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoRubro;
import com.plataformawebtthh.common.modelos.jpa.RhAusentismo;
import com.plataformawebtthh.common.modelos.jpa.RhCargo;
import com.plataformawebtthh.common.modelos.jpa.RhEstadoEmplea;
import com.plataformawebtthh.common.modelos.jpa.RhSeguro;
import com.plataformawebtthh.common.modelos.jpa.RhTipoContrato;

import lombok.*;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class NominaContextoDTO {

    private GeContacto empleado;

    private NoCabeceraRol cabeceraRol;

    private RhTipoContrato contrato;

    private RhCargo cargo;

    private RhEstadoEmplea estadoEmpleado;

    private RhSeguro seguro;

    private BigDecimal sueldo;

    private List<NoRubro> rubrosAplicables;

    private List<NoCabRubrFijo> rubrosFijos;

    private List<RhAusentismo> ausentismos;

    private List<NoDetPrestamo> prestamos;

    private List<AsDetResuAsi> asistencias;
    
    private BigDecimal horasExtra50;

    private BigDecimal horasExtra100;

    private BigDecimal horasAtraso;

    private BigDecimal valorHorasExtras;

    private BigDecimal valorDescuentosAsistencia;

}
