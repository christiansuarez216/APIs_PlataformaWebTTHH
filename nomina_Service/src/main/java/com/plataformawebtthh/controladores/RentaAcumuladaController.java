/**
 * 
 */
package com.plataformawebtthh.controladores;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.dto.response.RentaResponse;
import com.plataformawebtthh.repositorios.RhRentaAcumuladaRepository;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/v1/nomina/renta")
@RequiredArgsConstructor
public class RentaAcumuladaController {

    private final RhRentaAcumuladaRepository repository;

    @GetMapping
    public ResponseEntity<ApiResponse<RentaResponse>> consultar(
            @RequestParam Integer idGecon,
            @RequestParam Integer anio,
            @RequestParam Integer idSicom) {

        var renta = repository.obtenerVigente(
                idGecon,
                anio,
                idSicom,
                CoreUtils.FECHA_MAXIMA)
                .orElseThrow();

        RentaResponse dto =
                RentaResponse.builder()
                        .idGecon(renta.getIdGecon())
                        .anio(renta.getAnioRhrac())
                        .ingresoGravado(renta.getIngresoGravadoRhrac())
                        .aporteIess(renta.getAporteIessRhrac())
                        .baseImponible(renta.getBaseRentaRhrac())
                        .impuestoRetenido(renta.getImpuestoRetenidoRhrac())
                        .build();

        return ResponseEntity.ok(
                ApiResponse.<RentaResponse>builder()
                        .mensaje("Información de renta consultada correctamente")
                        .data(dto)
                        .timestamp(System.currentTimeMillis())
                        .build());
    }
}
