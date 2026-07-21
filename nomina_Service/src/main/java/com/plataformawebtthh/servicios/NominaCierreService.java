package com.plataformawebtthh.servicios;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.excepciones.BusinessException;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.repositorios.NoCabeceraRolRepository;
import com.plataformawebtthh.servicios.impl.NominaCierreServiceImpl;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
@Transactional
public class NominaCierreService
        implements NominaCierreServiceImpl {

    private final NoCabeceraRolRepository
            cabeceraRepository;

    private static final Integer
            ESTADO_CERRADO = 4;

    @Override
    public void cerrarRol(
            Long idNocro,
            Integer idSicom) {

        NoCabeceraRol rol =
                cabeceraRepository
                .findByIdIdNocroAndIdIdSicomAndIdFechaHasta(
                        idNocro,
                        idSicom,
                        CoreUtils.FECHA_MAXIMA)
                .orElseThrow(
                        () -> new RuntimeException(
                                "Rol no encontrado"));

        if (rol.getNoEstadoRol() == null) {

            throw new BusinessException(
                    "El rol no tiene estado");
        }

        if (!rol.getNoEstadoRol()
                .esCalculado()) {

            throw new BusinessException(
                    "Solo roles calculados pueden cerrarse");
        }
        
        if (rol.getNoEstadoRol() != null
                && rol.getNoEstadoRol()
                      .esCerrado()) {

            throw new BusinessException(
                    "El rol está cerrado y no puede recalcularse.");
        }

        rol.setIdNoesr(
                ESTADO_CERRADO);

        cabeceraRepository.save(
                rol);
    }
}