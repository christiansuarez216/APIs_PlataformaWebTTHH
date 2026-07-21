/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.List;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamoPK;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolEmpl;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.repositorios.NoDetPrestamoRepository;
import com.plataformawebtthh.repositorios.NoDetaRolEmplRepository;
import com.plataformawebtthh.servicios.impl.PostNominaProcessorImpl;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class PrestamoPostNominaProcessor
        implements PostNominaProcessorImpl {

    private final NoDetPrestamoRepository repository;

    private final NoDetaRolEmplRepository repositoryEmpl;

    private final PrestamoPagoService prestamoPagoService;

    @Override
    public void ejecutar(
            NoCabeceraRol rol,
            String usuario,
            Timestamp fechaEjecucion) {

        List<NoDetaRolEmpl> empleados =
                repositoryEmpl.obtenerEmpleadosRol(
                        rol.getId().getIdNocro(),
                        rol.getId().getIdSicom(),
                        rol.getId().getFechaHasta());

        LocalDate fechaProceso =
                rol.getFechaFinalNocro()
                        .toInstant()
                        .atZone(ZoneId.systemDefault())
                        .toLocalDate();

        for (NoDetaRolEmpl detalle : empleados) {

            List<NoDetPrestamo> cuotas =
                    repository.obtenerCuotasProcesar(
                            detalle.getIdGecon(),
                            rol.getId().getIdSicom(),
                            fechaProceso,
                            rol.getId().getFechaHasta());

            for (NoDetPrestamo cuota : cuotas) {

                prestamoPagoService.registrarPago(
                        cuota.getId().getIdNodpr(),
                        cuota.getSaldoNodpr(),
                        fechaProceso,
                        rol.getId().getIdSicom(),
                        detalle.getIdSisuc(),
                        "Cuota descontada automáticamente en nómina",
                        "NOM",
                        usuario);
            }
        }
    }
}
