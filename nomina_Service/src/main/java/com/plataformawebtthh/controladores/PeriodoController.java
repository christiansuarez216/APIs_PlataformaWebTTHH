/**
 * 
 */
package com.plataformawebtthh.controladores;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.plataformawebtthh.servicios.PeriodoService;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/v1/nomina/contabilidad/periodos")
@RequiredArgsConstructor
public class PeriodoController {

    private final PeriodoService service;

    @GetMapping
    public ResponseEntity<?> listar() {

        return ResponseEntity.ok(
                service.listar());
    }
}
