/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.sql.Timestamp;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.excepciones.BusinessException;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.repositorios.NoCabeceraRolRepository;
import com.plataformawebtthh.repositorios.NoDetaRolEmplRepository;
import com.plataformawebtthh.repositorios.NoDetaRolRubrRepository;
import com.plataformawebtthh.servicios.impl.NominaReprocesoServiceImpl;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
@Transactional
public class NominaReprocesoService
        implements NominaReprocesoServiceImpl {

    private final NoCabeceraRolRepository
            cabeceraRepository;

    private final NoDetaRolEmplRepository
            nodreRepository;

    private final NoDetaRolRubrRepository
            nodrrRepository;

    private final NominaCalculoService
            nominaCalculoService;

    @Override
    public void reprocesarRol(
            Long idNocro,
            Integer idSicom,
            String usuario) {
    	
        NoCabeceraRol rol =
                cabeceraRepository
                .findByIdIdNocroAndIdIdSicomAndIdFechaHasta(
                        idNocro,
                        idSicom,
                        CoreUtils.FECHA_MAXIMA)
                .orElseThrow();

        if (rol.getNoEstadoRol()
                .esCerrado()) {

            throw new BusinessException(
                    "No se puede reprocesar un rol cerrado");
        }

        var detalles =
                nodreRepository
                .findByIdNocroAndIdIdSicomAndIdFechaHasta(
                        idNocro,
                        idSicom,
                        CoreUtils.FECHA_MAXIMA);

        for (var detalle : detalles) {

            nodrrRepository
                    .deleteByIdNodreAndIdIdSicomAndIdFechaHasta(
                            detalle.getId()
                                   .getIdNodre(),
                            idSicom,
                            CoreUtils.FECHA_MAXIMA);
        }

        nodreRepository
                .deleteByIdNocroAndIdIdSicomAndIdFechaHasta(
                        idNocro,
                        idSicom,
                        CoreUtils.FECHA_MAXIMA);

        nominaCalculoService
                .procesarRol(
                        idNocro,
                        idSicom,
                        usuario);
    }
}
