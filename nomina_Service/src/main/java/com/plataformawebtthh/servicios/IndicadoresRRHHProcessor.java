/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.List;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolEmpl;
import com.plataformawebtthh.common.modelos.jpa.RhIndicadorMensual;
import com.plataformawebtthh.common.modelos.jpa.RhIndicadorMensualPK;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.repositorios.NoDetaRolEmplRepository;
import com.plataformawebtthh.repositorios.RhIndicadorMensualRepository;
import com.plataformawebtthh.servicios.impl.PostNominaProcessorImpl;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class IndicadoresRRHHProcessor
        implements PostNominaProcessorImpl {

    private final RhIndicadorMensualRepository repository;

    private final NoDetaRolEmplRepository nodreRepository;

    @Override
    public void ejecutar(
            NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

        List<NoDetaRolEmpl> empleados =
                nodreRepository.obtenerEmpleadosRol(
                        rol.getId().getIdNocro(),
                        rol.getId().getIdSicom(),
                        rol.getId().getFechaHasta());

        BigDecimal ingresos =
                BigDecimal.ZERO;

        BigDecimal egresos =
                BigDecimal.ZERO;

        BigDecimal neto =
                BigDecimal.ZERO;

        BigDecimal horasExtra =
                BigDecimal.ZERO;

        BigDecimal horasAtraso =
                BigDecimal.ZERO;

        BigDecimal provisiones =
                BigDecimal.ZERO;

        for (NoDetaRolEmpl item : empleados) {

            ingresos =
                    ingresos.add(
                            item.getTotalIngresosNodre());

            egresos =
                    egresos.add(
                            item.getTotalEgresosNodre());

            neto =
                    neto.add(
                            item.getTotalNetoNodre());

            horasExtra =
                    horasExtra.add(
                            item.getHorasExtraNodre());

            horasAtraso =
                    horasAtraso.add(
                            item.getHorasAtrasoNodre());

            provisiones =
                    provisiones.add(
                            item.getTotalProvisionesNodre());
        }

        RhIndicadorMensual indicador =
                RhIndicadorMensual.builder()

                .id(
                    RhIndicadorMensualPK.builder()
                        .idRhind(
                            repository.obtenerSiguienteId())
                        .idSicom(
                            rol.getId().getIdSicom())
                        .fechaHasta(CoreUtils.FECHA_MAXIMA)
                        .build())

                .anioRhind(
                        rol.getFechaFinalNocro()
                           .toInstant()
                           .atZone(
                               java.time.ZoneId.systemDefault())
                           .getYear())

                .mesRhind(
                        rol.getFechaFinalNocro()
                           .toInstant()
                           .atZone(
                               java.time.ZoneId.systemDefault())
                           .getMonthValue())

                .empleadosRhind(
                        empleados.size())

                .ingresosRhind(
                        ingresos)

                .egresosRhind(
                        egresos)

                .netoRhind(
                        neto)

                .horasExtraRhind(
                        horasExtra)

                .horasAtrasoRhind(
                        horasAtraso)

                .provisionesRhind(
                        provisiones)
                
                .usuCreacion(usuario)
                .fechaCreacion(fechaEjecucion)
                .fechaDesde(fechaEjecucion)

                .build();

        repository.save(indicador);
    }
}
