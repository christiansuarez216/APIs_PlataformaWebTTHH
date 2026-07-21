package com.plataformawebtthh.controladores;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.dto.request.AprobacionPrestamoRequest;
import com.plataformawebtthh.dto.request.PagoPrestamoRequest;
import com.plataformawebtthh.dto.request.PrestamoRequest;
import com.plataformawebtthh.dto.response.CuotaPrestamoResponse;
import com.plataformawebtthh.dto.response.PagoPrestamoResponse;
import com.plataformawebtthh.dto.response.PrestamoDetalleResponse;
import com.plataformawebtthh.dto.response.PrestamoResponse;
import com.plataformawebtthh.dto.response.PrestamoResumenResponse;
import com.plataformawebtthh.dto.response.ResultadoLiquidacionPrestamoResponse;
import com.plataformawebtthh.servicios.PrestamoLiquidacionService;
import com.plataformawebtthh.servicios.PrestamoService;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/v1/prestamos")
@RequiredArgsConstructor
public class PrestamoController {

    private final PrestamoService prestamoService;

    private final PrestamoLiquidacionService prestamoLiquidacionService;

    /**
     * Lista préstamos.
     */
    @GetMapping("/lista/{idSicom}")
    @PreAuthorize(
    	    "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<List<PrestamoResponse>>> listarPrestamos(
            @PathVariable Integer idSicom) {

        return ResponseEntity.ok(
                prestamoService.listarPrestamos(idSicom));
    }

    /**
     * Lista préstamos por empleado.
     */
    @GetMapping("/empleado")
    public ResponseEntity<ApiResponse<List<PrestamoResponse>>> listarPrestamosEmpleado(
            @RequestParam Integer idGecon,
            @RequestParam Integer idSicom) {

        return ResponseEntity.ok(
                prestamoService.listarPrestamosEmpleado(
                        idGecon,
                        idSicom));
    }

    /**
     * Detalle préstamo.
     */
    @GetMapping("/detalle")
    @PreAuthorize(
    	    "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<PrestamoDetalleResponse>> detallePrestamo(
            @RequestParam Long idPrestamo,
            @RequestParam Integer idSicom) {

        return ResponseEntity.ok(
                prestamoService.obtenerDetallePrestamo(
                        idPrestamo,
                        idSicom));
    }

    /**
     * Crear / editar préstamo.
     */
    @PostMapping("/procesar")
    @PreAuthorize(
    "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")

    public ResponseEntity<ApiResponse<Long>> procesarPrestamo(
            @RequestBody PrestamoRequest request) {

        return ResponseEntity.ok(
                prestamoService.procesarPrestamo(
                        request,
                        request.getUsername()));
    }

    /**
     * Tabla amortización.
     */
    @GetMapping("/cuotas")
    @PreAuthorize(
    	    "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<List<CuotaPrestamoResponse>>> obtenerCuotas(
            @RequestParam Long idPrestamo,
            @RequestParam Integer idSicom) {

        return ResponseEntity.ok(
                prestamoService.obtenerCuotas(
                        idPrestamo,
                        idSicom));
    }

    /**
     * Pago manual.
     */
    @PostMapping("/cuota/pagar")
    @PreAuthorize(
    	    "hasAnyRole('JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<Long>> registrarPago(
            @RequestBody PagoPrestamoRequest request) {

        return ResponseEntity.ok(
                prestamoService.registrarPagoCuota(
                        request,
                        request.getUsername()));
    }

    /**
     * Historial pagos cuota.
     */
    @GetMapping("/cuota/pagos")
    @PreAuthorize(
    	    "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<List<PagoPrestamoResponse>>> consultarPagos(
            @RequestParam Long idCuota,
            @RequestParam Integer idSicom) {

        return ResponseEntity.ok(
                prestamoService.obtenerPagosCuota(
                        idCuota,
                        idSicom));
    }

    /**
     * Resumen préstamo.
     */
    @GetMapping("/resumen")
    @PreAuthorize(
    	    "hasAnyRole('EMP_TTHH','JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<PrestamoResumenResponse>> resumenPrestamo(
            @RequestParam Long idPrestamo,
            @RequestParam Integer idSicom) {

        return ResponseEntity.ok(
                prestamoService.obtenerResumenPrestamo(
                        idPrestamo,
                        idSicom));
    }

    /**
     * Aplicar descuento desde liquidación.
     *
     * Este endpoint normalmente será consumido
     * internamente por liquidaciones.
     */
    @PostMapping("/liquidacion/aplicar")
    @PreAuthorize(
    	    "hasAnyRole('JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<ResultadoLiquidacionPrestamoResponse>>
            aplicarLiquidacion(
                    @RequestParam Integer idGecon,
                    @RequestParam Integer idSicom,
                    @RequestParam Integer idSisuc,
                    @RequestParam BigDecimal valorLiquidacion,
                    @RequestParam Long idLiquidacion,
                    @RequestParam String usuario) {

        return ResponseEntity.ok(
                ApiResponse.success(
                        prestamoLiquidacionService
                                .aplicarDescuentoPrestamos(
                                        idGecon,
                                        idSicom,
                                        idSisuc,
                                        valorLiquidacion,
                                        idLiquidacion,
                                        usuario),
                        "Liquidación procesada correctamente"));
    }
    
    @PostMapping("/aprobar")
    @PreAuthorize(
    "hasAnyRole('JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<Long>> aprobarPrestamo(
            @RequestBody AprobacionPrestamoRequest request) {

        return ResponseEntity.ok(
                prestamoService.aprobarPrestamo(
                        request));
    }
    
    @PostMapping("/rechazar")
    @PreAuthorize(
    	    "hasAnyRole('JEFE_TTHH','ADMIN')")
    public ResponseEntity<ApiResponse<Long>> rechazarPrestamo(
            @RequestBody AprobacionPrestamoRequest request) {

        return ResponseEntity.ok(
                prestamoService.rechazarPrestamo(
                        request));
    }
}