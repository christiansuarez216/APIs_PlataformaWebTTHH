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
import com.plataformawebtthh.dto.response.ProvisionesResponse;
import com.plataformawebtthh.repositorios.NoAcumuladoProvisionRepository;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/v1/nomina/provisiones")
@RequiredArgsConstructor
public class ProvisionController {

    private final NoAcumuladoProvisionRepository repository;

    @GetMapping
    public ResponseEntity<ApiResponse<ProvisionesResponse>> consultar(
            @RequestParam Integer idGecon,
            @RequestParam Integer anio,
            @RequestParam Integer idSicom) {

        var provision = repository.obtenerVigente(
                idGecon,
                anio,
                idSicom,
                CoreUtils.FECHA_MAXIMA)
                .orElseThrow();

        ProvisionesResponse dto =
                ProvisionesResponse.builder()
                        .idGecon(provision.getIdGecon())
                        .anio(provision.getAnioNoacp())
                        .decimoTercero(provision.getDecimoTerceroNoacp())
                        .decimoCuarto(provision.getDecimoCuartoNoacp())
                        .fondoReserva(provision.getFondoReservaNoacp())
                        .build();

        return ResponseEntity.ok(
                ApiResponse.<ProvisionesResponse>builder()
                        .mensaje("Provisiones consultadas correctamente")
                        .data(dto)
                        .timestamp(System.currentTimeMillis())
                        .build());
    }
}
