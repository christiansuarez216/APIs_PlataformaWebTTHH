/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.AsDetResuAsi;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.repositorios.AsDetResuAsiRepository;
import com.plataformawebtthh.servicios.impl.PostNominaProcessorImpl;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class AsistenciaPostNominaProcessor
        implements PostNominaProcessorImpl {

    private final AsDetResuAsiRepository repository;

    @Override
    public void ejecutar(
            NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

        List<AsDetResuAsi> registros =
                repository.obtenerPendientesNomina(
                        rol.getId().getIdSicom(),
                        rol.getId().getFechaHasta());

        registros.stream()
                .map(AsDetResuAsi::getIdGecon)
                .distinct()
                .forEach(idGecon ->

                        repository.marcarProcesadoEmpleado(
                                idGecon,
                                rol.getId().getIdSicom(),
                                rol.getId().getIdNocro(),
                                rol.getId().getFechaHasta()));
    }
}
