/**
 * 
 */
package com.plataformawebtthh.controladores;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.plataformawebtthh.repositorios.CoCabComprobanteRepository;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/v1/nomina/comprobantes")
@RequiredArgsConstructor
public class ComprobanteController {

    private final CoCabComprobanteRepository repository;

    @GetMapping
    public ResponseEntity<?> listar() {

        return ResponseEntity.ok(
                repository.findAll());
    }
}
