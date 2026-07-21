/**
 * 
 */
package com.plataformawebtthh.controladores;

import java.util.List;

import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.dto.response.ComprobanteDetalleResponse;
import com.plataformawebtthh.dto.response.CorridaNominaDetalleResponse;
import com.plataformawebtthh.dto.response.CorridaNominaResponse;
import com.plataformawebtthh.dto.response.CrearCorridaResponse;
import com.plataformawebtthh.dto.response.EstadoNominaResponse;
import com.plataformawebtthh.dto.response.NominaEmpleadoDetalleResponse;
import com.plataformawebtthh.dto.response.NominaEmpleadoResponse;
import com.plataformawebtthh.servicios.NominaCalculoService;
import com.plataformawebtthh.servicios.NominaCierreService;
import com.plataformawebtthh.servicios.NominaReprocesoService;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/v1/nomina")
@RequiredArgsConstructor
public class NominaController {

    private final NominaCalculoService calculoService;

    private final NominaReprocesoService reprocesoService;

    private final NominaCierreService cierreService;
    
    @GetMapping("/lista")
    @PreAuthorize(
        "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<List<CorridaNominaResponse>>> listarCorridas(
            @RequestParam Integer idSicom) {

        return ResponseEntity.ok(
                calculoService.listarCorridas(idSicom));
    }
    
    @GetMapping("/lista/detalle")
    @PreAuthorize(
        "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<CorridaNominaDetalleResponse>>
            obtenerDetalleCorrida(
                    @RequestParam Long idNocro,
                    @RequestParam Integer idSicom) {

        return ResponseEntity.ok(
                calculoService.obtenerDetalleCorrida(
                        idNocro,
                        idSicom));
    }
    
    @GetMapping("/lista/empleados")
    @PreAuthorize(
        "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<List<NominaEmpleadoResponse>>>
    listarEmpleadosCorrida(
            @RequestParam Long idNocro,
            @RequestParam Integer idSicom) {

        return ResponseEntity.ok(
                calculoService.listarEmpleadosCorrida(
                        idNocro,
                        idSicom));
    }
    
    @GetMapping("/lista/empleado/detalle")
    @PreAuthorize(
        "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")
    public ResponseEntity<
            ApiResponse<List<NominaEmpleadoDetalleResponse>>>
    obtenerDetalleEmpleado(
            @RequestParam Long idNodre,
            @RequestParam Integer idSicom) {

        return ResponseEntity.ok(
                calculoService.obtenerDetalleEmpleado(
                        idNodre,
                        idSicom));
    }
    
    @GetMapping("/comprobante/detalle")
    @PreAuthorize(
        "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")
    public ResponseEntity<
            ApiResponse<List<ComprobanteDetalleResponse>>>
    obtenerDetalleComprobante(
            @RequestParam Long idCocom,
            @RequestParam Integer idSicom) {

        return ResponseEntity.ok(
        		calculoService
                        .obtenerDetalleComprobante(
                                idCocom,
                                idSicom));
    }

    @PostMapping("/crear")
    @PreAuthorize(
            "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<CrearCorridaResponse>> crear(
            @RequestParam Integer idSicom,
            @RequestParam Integer idSisuc,
            @RequestParam String usuario,
            @RequestParam Integer anio,
            @RequestParam Integer mes) {

        Long idNocro =
                calculoService.crearRol(
                        idSicom,
                        idSisuc,
                        anio,
                        mes,
                        usuario);

        CrearCorridaResponse response =
                CrearCorridaResponse.builder()
                        .idNocro(idNocro)
                        .periodo(
                                CoreUtils.formatearPeriodoNomina(
                                        anio,
                                        mes))
                        .build();

        return ResponseEntity.ok(
                ApiResponse.<CrearCorridaResponse>builder()
                        .mensaje("Rol de nómina creada correctamente")
                        .data(response)
                        .timestamp(System.currentTimeMillis())
                        .build());
    }
    
    @PostMapping("/procesar")
    @PreAuthorize(
            "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")
    public ResponseEntity<?> procesar(
            @RequestParam Long idNocro,
            @RequestParam Integer idSicom,
            @RequestParam String usuario) {

        calculoService.procesarRol(
                idNocro,
                idSicom,
                usuario);

        return ResponseEntity.ok(
                ApiResponse.<EstadoNominaResponse>builder()
                        .mensaje("Nómina procesada correctamente")
                        .data(null)
                        .timestamp(System.currentTimeMillis())
                        .build());
    }

    @PostMapping("/reprocesar")
    @PreAuthorize(
            "hasAnyRole('JEFE_TTHH','ADMIN')")
    public ResponseEntity<?> reprocesar(
            @RequestParam Long idNocro,
            @RequestParam Integer idSicom,
            @RequestParam String usuario) {

        reprocesoService.reprocesarRol(
                idNocro,
                idSicom,
                usuario);

        return ResponseEntity.ok(
                ApiResponse.<EstadoNominaResponse>builder()
                        .mensaje("Nómina reprocesada correctamente")
                        .data(null)
                        .timestamp(System.currentTimeMillis())
                        .build());

    }

    @PostMapping("/cerrar")
    @PreAuthorize(
            "hasAnyRole('JEFE_TTHH','ADMIN')")
    public ResponseEntity<?> cerrar(
            @RequestParam Long idNocro,
            @RequestParam Integer idSicom) {

        cierreService.cerrarRol(
                idNocro,
                idSicom);

        return ResponseEntity.ok(
                ApiResponse.<EstadoNominaResponse>builder()
                        .mensaje("Nómina cerrada correctamente")
                        .data(null)
                        .timestamp(System.currentTimeMillis())
                        .build());

    }
}
