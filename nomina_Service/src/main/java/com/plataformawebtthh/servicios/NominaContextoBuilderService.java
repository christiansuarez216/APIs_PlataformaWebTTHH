/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.Collections;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.plataformawebtthh.common.modelos.jpa.AsDetResuAsi;
import com.plataformawebtthh.common.modelos.jpa.GeContacto;
import com.plataformawebtthh.common.modelos.jpa.NoCabRubrFijo;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoRubro;
import com.plataformawebtthh.common.modelos.jpa.NoRubroContrat;
import com.plataformawebtthh.common.modelos.jpa.RhAusentismo;
import com.plataformawebtthh.dto.request.NominaContextoDTO;
import com.plataformawebtthh.repositorios.AsDetResuAsiRepository;
import com.plataformawebtthh.repositorios.NoCabRubrFijoRepository;
import com.plataformawebtthh.repositorios.NoDetPrestamoRepository;
import com.plataformawebtthh.repositorios.NoRubroContratRepository;
import com.plataformawebtthh.repositorios.RhAusentismoRepository;
import com.plataformawebtthh.servicios.impl.NominaContextoBuilderServiceImpl;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
@Transactional(readOnly = true)
public class NominaContextoBuilderService
        implements NominaContextoBuilderServiceImpl {

    private final NoRubroContratRepository rubroContratRepository;

    private final NoCabRubrFijoRepository rubroFijoRepository;

    private final RhAusentismoRepository ausentismoRepository;

    private final NoDetPrestamoRepository prestamoRepository;

    private final AsDetResuAsiRepository asistenciaRepository;

    @Override
    public NominaContextoDTO construir(
            GeContacto empleado,
            NoCabeceraRol cabeceraRol) {

        if (empleado == null) {
            throw new IllegalArgumentException(
                    "El empleado es obligatorio");
        }

        if (cabeceraRol == null) {
            throw new IllegalArgumentException(
                    "La cabecera de rol es obligatoria");
        }

        Integer idSicom =
                empleado.getId().getIdSicom();

        Timestamp fechaHasta =
                empleado.getId().getFechaHasta();

        /*Integer idGecon =
                empleado.getId().getIdGecon();*/

        List<NoRubro> rubrosAplicables =
                obtenerRubrosContrato(
                        empleado,
                        idSicom,
                        fechaHasta);

        List<NoCabRubrFijo> rubrosFijos =
                obtenerRubrosFijos(
                        empleado,
                        idSicom,
                        fechaHasta);

        List<RhAusentismo> ausentismos =
                obtenerAusentismos(
                        empleado,
                        cabeceraRol,
                        idSicom,
                        fechaHasta);

        List<NoDetPrestamo> prestamos =
                obtenerPrestamos(
                        empleado,
                        idSicom,
                        fechaHasta);

        List<AsDetResuAsi> asistencias =
                obtenerAsistencias(
                        empleado,
                        cabeceraRol,
                        idSicom,
                        fechaHasta);

        return NominaContextoDTO.builder()
                .empleado(empleado)
                .cabeceraRol(cabeceraRol)

                .contrato(
                        empleado.getRhTipoContrato())

                .cargo(
                        empleado.getRhCargo())

                .estadoEmpleado(
                        empleado.getRhEstadoEmplea())

                .seguro(
                        empleado.getRhSeguro())

                .sueldo(
                        Optional.ofNullable(
                                empleado.getSueldoGecon())
                                .orElse(BigDecimal.ZERO))

                .rubrosAplicables(rubrosAplicables)

                .rubrosFijos(rubrosFijos)

                .ausentismos(ausentismos)

                .prestamos(prestamos)

                .asistencias(asistencias)

                .build();
    }

    private List<NoRubro> obtenerRubrosContrato(
            GeContacto empleado,
            Integer idSicom,
            Timestamp fechaHasta) {

        if (empleado.getIdRhtco() == null) {
            return Collections.emptyList();
        }

        List<NoRubroContrat> contratos =
                rubroContratRepository
                        .obtenerRubrosContrato(
                                idSicom,
                                empleado.getIdRhtco(),
                                fechaHasta);

        if (contratos == null) {
            return Collections.emptyList();
        }

        return contratos.stream()
                .map(NoRubroContrat::getNoRubro)
                .filter(r -> r != null)
                .collect(Collectors.toList());
    }

    private List<NoCabRubrFijo> obtenerRubrosFijos(
            GeContacto empleado,
            Integer idSicom,
            Timestamp fechaHasta) {

        try {

            return Optional.ofNullable(
                            rubroFijoRepository
                                    .obtenerRubrosFijosEmpleado(
                                            empleado.getId().getIdGecon(),
                                            idSicom,
                                            fechaHasta))
                    .orElse(Collections.emptyList());

        } catch (Exception e) {

            return Collections.emptyList();
        }
    }

    private List<RhAusentismo> obtenerAusentismos(
            GeContacto empleado,
            NoCabeceraRol rol,
            Integer idSicom,
            Timestamp fechaHasta) {

        try {

            return Optional.ofNullable(
                            ausentismoRepository
                                    .obtenerAusentismosPeriodo(
                                            empleado.getId().getIdGecon(),
                                            idSicom,
                                            rol.getFechaIniciNocro(),
                                            rol.getFechaFinalNocro(),
                                            fechaHasta))
                    .orElse(Collections.emptyList());

        } catch (Exception e) {

            return Collections.emptyList();
        }
    }


    private List<NoDetPrestamo> obtenerPrestamos(
            GeContacto empleado,
            Integer idSicom,
            Timestamp fechaHasta) {

        try {

            return Optional.ofNullable(
                            prestamoRepository
                                    .obtenerCuotasPendientesEmpleado(
                                            empleado.getId().getIdGecon(),
                                            idSicom,
                                            fechaHasta))
                    .orElse(Collections.emptyList());

        } catch (Exception e) {

            return Collections.emptyList();
        }
    }

    private List<AsDetResuAsi> obtenerAsistencias(
            GeContacto empleado,
            NoCabeceraRol rol,
            Integer idSicom,
            Timestamp fechaHasta) {

        try {

            return Optional.ofNullable(
                    asistenciaRepository
                            .obtenerPendientesNomina(
                                    idSicom,
                                    fechaHasta))
                    .orElse(Collections.emptyList());

        } catch (Exception e) {

            return Collections.emptyList();
        }
    }

}
