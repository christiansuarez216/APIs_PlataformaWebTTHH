package com.plataformawebtthh.servicios;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.RhAusentismo;
import com.plataformawebtthh.repositorios.RhAusentismoRepository;
import com.plataformawebtthh.servicios.impl.PostNominaProcessorImpl;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class AusentismoPostNominaProcessor
        implements PostNominaProcessorImpl {

    private final RhAusentismoRepository repository;

    @Override
    public void ejecutar(
            NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

        List<RhAusentismo> ausentismos =
                repository.obtenerAusentismosPeriodo(
                        null,
                        rol.getId().getIdSicom(),
                        rol.getFechaIniciNocro(),
                        rol.getFechaFinalNocro(),
                        rol.getId().getFechaHasta());

        for (RhAusentismo item : ausentismos) {

            if (Boolean.TRUE.equals(
                    item.getProcesadoRhaus())) {

                continue;
            }

            repository.marcarProcesado(
                    item.getId().getIdRhaus(),
                    rol.getId().getIdNocro(),
                    rol.getId().getFechaHasta());
        }
    }
}