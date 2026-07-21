/**
 * 
 */
package com.plataformawebtthh.controladores;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.modelos.jpa.RhAusentismo;
import com.plataformawebtthh.dto.AusentismoDTO;
import com.plataformawebtthh.servicios.AusentismosService;

/**
 * 
 */
@RestController
@RequestMapping("/api/v1/asistencias/ausentismos")
public class AusentismosController {

    @Autowired
    private AusentismosService ausentismoService;

    // 1. LISTAR
    @GetMapping("/listar")
    public ResponseEntity<ApiResponse<List<AusentismoDTO>>> listar(
    		@RequestParam Integer idSicom, 
    		@RequestParam Integer idSisuc) {
        return ResponseEntity.ok(ausentismoService.listarAusentismosVigentes(idSicom, idSisuc));
    }

    // 2. GUARDAR / ACTUALIZAR (Upsert)
    @PostMapping("/guardar")
    public ResponseEntity<ApiResponse<?>> guardar(@RequestBody AusentismoDTO dto, 
    		@RequestParam String usuario) {
        return ResponseEntity.ok(ausentismoService.guardarAusentismo(dto, usuario));
    }

    // 3. ELIMINAR CABECERA
    @DeleteMapping("/eliminar")
    public ResponseEntity<ApiResponse<String>> eliminar(@RequestParam Long idRhaus, 
    													@RequestParam Integer idSicom, 
    													@RequestParam String usuario) {
        return ResponseEntity.ok(ausentismoService.eliminarAusentismo(idRhaus, idSicom, usuario));
    }

    // 4. CONSULTAR SALDO VACACIONES
    @GetMapping("/saldo")
    public ResponseEntity<ApiResponse<BigDecimal>> consultarSaldo(@RequestParam Integer idGecon, 
    		@RequestParam Integer idSicom) {
        return ResponseEntity.ok(ausentismoService.calcularSaldoVacaciones(idGecon, idSicom));
    }
    
    // 5. ELIMINAR DETALLE
    @DeleteMapping("/eliminarDetalle")
    public ResponseEntity<ApiResponse<String>> eliminarDetalle(
    		@RequestParam Long idDetalle, 
    		@RequestParam Integer idSicom, 
    		@RequestParam String usuario) {
        
        return ResponseEntity.ok(ausentismoService.eliminarDetalleEspecifico(idDetalle, idSicom, usuario));
    }
    
    @PostMapping("/cambiarEstado")
    public ResponseEntity<ApiResponse<RhAusentismo>> cambiarEstado(
    		@RequestParam Long idRhaus,
    		@RequestParam Integer idSicom,
    		@RequestParam String nuevoEstado,
    		@RequestParam String usuario) {
        
        return ResponseEntity.ok(ausentismoService.cambiarEstadoAusentismo(idRhaus, idSicom, nuevoEstado, usuario));
    }
}