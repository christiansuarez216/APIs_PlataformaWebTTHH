/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.sql.Timestamp;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.servicios.impl.PostNominaProcessorImpl;

import lombok.RequiredArgsConstructor;

/**
 * 
 */
@Service
@RequiredArgsConstructor
public class ContabilidadPostNominaProcessor
        implements PostNominaProcessorImpl {

    private final NominaContabilidadService service;

    @Override
    public void ejecutar(
            NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

        service.generarComprobante(
                rol, usuario, fechaEjecucion);
    }
}
