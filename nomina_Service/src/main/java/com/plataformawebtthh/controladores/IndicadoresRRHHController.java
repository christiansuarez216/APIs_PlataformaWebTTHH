/**
 * 
 */
package com.plataformawebtthh.controladores;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.modelos.jpa.RhIndicadorMensual;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.dto.response.IndicadoresNominaResponse;
import com.plataformawebtthh.repositorios.RhIndicadorMensualRepository;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/v1/nomina/indicadores")
@RequiredArgsConstructor
public class IndicadoresRRHHController {

    private final RhIndicadorMensualRepository repository;

    @GetMapping
    public ResponseEntity<ApiResponse<IndicadoresNominaResponse>> listar() {

        RhIndicadorMensual indicador =
                repository.findTopByOrderByAnioRhindDescMesRhindDesc()
                        .orElseThrow();

        IndicadoresNominaResponse dto =
                IndicadoresNominaResponse.builder()
                        .empleadosProcesados(indicador.getEmpleadosRhind())
                        .ingresosTotales(indicador.getIngresosRhind())
                        .egresosTotales(indicador.getEgresosRhind())
                        .netoPagado(indicador.getNetoRhind())
                        .provisiones(indicador.getProvisionesRhind())
                        .horasExtras(indicador.getHorasExtraRhind())
                        .horasAtraso(indicador.getHorasAtrasoRhind())
                        .periodo(
                                CoreUtils.formatearPeriodoNomina(
                                        indicador.getAnioRhind(),
                                        indicador.getMesRhind()))
                        .anio(indicador.getAnioRhind())
                        .build();

        return ResponseEntity.ok(
                ApiResponse.<IndicadoresNominaResponse>builder()
                        .mensaje("Indicadores consultados correctamente")
                        .data(dto)
                        .timestamp(System.currentTimeMillis())
                        .build());
    }
}