/**
 * 
 */
package com.plataformawebtthh.controladores;

import java.sql.Timestamp;

import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.repositorios.NoCabeceraRolRepository;
import com.plataformawebtthh.servicios.NominaContabilidadService;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/v1/nomina/contabilidad")
@RequiredArgsConstructor
public class ContabilidadController {

    private final NominaContabilidadService service;

    private final NoCabeceraRolRepository rolRepository;

    @PostMapping("/contabilizar")
    @PreAuthorize(
            "hasAnyRole('JEFE_TTHH','ADMIN')")
    public ResponseEntity<?> contabilizar(
            @RequestParam Long idNocro,
            @RequestParam Integer idSicom,
            @RequestParam String usuario) {

        NoCabeceraRol rol =
                rolRepository
                        .findByIdIdNocroAndIdIdSicomAndIdFechaHasta(
                                idNocro,
                                idSicom,
                                CoreUtils.FECHA_MAXIMA)
                        .orElseThrow();

        service.generarComprobante(
                rol, usuario, new Timestamp(System.currentTimeMillis()) );

        return ResponseEntity.ok(
                "Comprobante generado correctamente");
    }
}