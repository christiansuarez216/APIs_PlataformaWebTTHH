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
import com.plataformawebtthh.common.modelos.jpa.RhSaldoVacacion;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.dto.response.SaldoVacacionDTO;
import com.plataformawebtthh.repositorios.RhSaldoVacacionRepository;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/v1/nomina/vacaciones")
@RequiredArgsConstructor
public class VacacionesController {

    private final RhSaldoVacacionRepository repository;

    @GetMapping("/saldo")
    public ResponseEntity<ApiResponse<SaldoVacacionDTO>> obtenerSaldo(
            @RequestParam Integer idGecon,
            @RequestParam Integer idSicom) {

        RhSaldoVacacion saldo =
                repository.obtenerVigente(
                        idGecon,
                        idSicom,
                        CoreUtils.FECHA_MAXIMA)
                .orElseThrow();

        SaldoVacacionDTO dto =
                SaldoVacacionDTO.builder()
                        .idRhsav(saldo.getId().getIdRhsav())
                        .idGecon(saldo.getIdGecon())
                        .diasGenerados(saldo.getDiasGenerados())
                        .diasTomados(saldo.getDiasTomados())
                        .saldoDias(saldo.getSaldoDias())
                        .build();

        return ResponseEntity.ok(
                ApiResponse.<SaldoVacacionDTO>builder()
                        .mensaje("Saldo de vacaciones consultado correctamente")
                        .data(dto)
                        .timestamp(System.currentTimeMillis())
                        .build());
    }
}
