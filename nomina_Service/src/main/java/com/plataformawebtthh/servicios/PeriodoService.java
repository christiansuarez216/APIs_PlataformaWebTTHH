/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.CoPeriodo;
import com.plataformawebtthh.repositorios.CoPeriodoRepository;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

/**
 * 
 */
@Service
@RequiredArgsConstructor
@Transactional
public class PeriodoService {

    private final CoPeriodoRepository repository;

    public List<CoPeriodo> listar() {

        return repository.findAll();
    }

    public CoPeriodo obtenerPeriodo(
            Integer anio,
            Integer mes,
            Integer idSicom,
            Timestamp fechaHasta) {

        return repository.obtenerPeriodo(
                        anio,
                        mes,
                        idSicom,
                        fechaHasta)
                .orElseThrow(() ->
                        new RuntimeException(
                                "Periodo no encontrado"));
    }
}
