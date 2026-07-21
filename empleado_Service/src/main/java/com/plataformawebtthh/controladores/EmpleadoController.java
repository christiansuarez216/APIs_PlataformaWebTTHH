package com.plataformawebtthh.controladores;

import jakarta.validation.Valid;

import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.dto.Request.EmpleadoRequest;
import com.plataformawebtthh.dto.Response.EmpleadoDetalleResponse;
import com.plataformawebtthh.dto.Response.EmpleadoResponse;
import com.plataformawebtthh.servicios.EmpleadoService;

import lombok.RequiredArgsConstructor;

import java.util.List;

@RestController
@RequestMapping("/api/v1/empleados")
@RequiredArgsConstructor
public class EmpleadoController {

	private final EmpleadoService empleadoService;

    /**
     * GET: Lista ligera para el panel izquierdo de Sergio.
     * URL: /api/v1/empleados/lista/{idSicom}
     */
    @GetMapping("/lista/{idSicom}")
    public ResponseEntity<ApiResponse<List<EmpleadoResponse>>> listarActivos(@PathVariable Integer idSicom) {
        return ResponseEntity.ok(empleadoService.listarEmpleadosActivos(idSicom));
    }

    /**
     * GET: Detalle completo para el panel derecho al seleccionar un empleado.
     * URL: /api/v1/empleados/detalle?idGecon=1&idSicom=1
     */
    @GetMapping("/detalle")
    public ResponseEntity<ApiResponse<EmpleadoDetalleResponse>> obtenerDetalle(
            @RequestParam Integer idGecon, 
            @RequestParam Integer idSicom) {
        return ResponseEntity.ok(empleadoService.obtenerDetalleEmpleado(idGecon, idSicom));
    }
    
    /**
     * GET: Detalle completo por identificacion.
     * URL: /api/v1/empleados/detalleIdentificacion?identificacion=1&idSicom=1
     */
    @GetMapping("/detalleIdentificacion")
    public ResponseEntity<ApiResponse<EmpleadoDetalleResponse>> obtenerDetalleIdentificacion(
            @RequestParam String identificacion, 
            @RequestParam Integer idSicom) {
        return ResponseEntity.ok(empleadoService.obtenerEmpleadosIdentificacion(identificacion, idSicom));
    }

    /**
     * POST: Procesa el guardado o actualización (SCD Tipo 2).
     * URL: /api/v1/empleados/procesar
     */
    @PostMapping("/procesar")
    public ResponseEntity<ApiResponse<Integer>> procesar(@RequestBody EmpleadoRequest request) {
        // En un sistema real, el username vendría del SecurityContext (JWT)
        
        return ResponseEntity.ok(empleadoService.procesarEmpleado(request, request.getUsername()));
    }
}