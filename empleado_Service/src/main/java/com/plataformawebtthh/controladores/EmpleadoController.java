package com.plataformawebtthh.controladores;

import com.plataformawebtthh.modelos.Empleado;
import com.plataformawebtthh.servicios.EmpleadoService;

import jakarta.validation.Valid;

import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import lombok.RequiredArgsConstructor;

import java.util.List;

@RestController
@RequestMapping("/api/v1/asistencias/controlasistencia")
@RequiredArgsConstructor
public class EmpleadoController {

    private final EmpleadoService service;

    @PostMapping
    @PreAuthorize("hasAnyRole('ADMIN', 'JEFE_TTHH', 'EMPLEADO_TTHH')")
    public ResponseEntity<Empleado> create(@Valid @RequestBody Empleado empleado) {
        // Al usar @Valid, Spring valida el objeto ANTES de ejecutar este código
        return ResponseEntity.ok(service.guardar(empleado));
    }

    @GetMapping
    @PreAuthorize("hasAnyRole('ADMIN', 'JEFE_TTHH', 'EMPLEADO_TTHH')")
    public ResponseEntity<List<Empleado>> listar() {
        return ResponseEntity.ok(service.listar());
    }

    @GetMapping("/{id}")
    @PreAuthorize("hasAnyRole('ADMIN', 'JEFE_TTHH', 'EMPLEADO_TTHH')")
    public ResponseEntity<Empleado> getById(@PathVariable Long id) {
        return ResponseEntity.ok(service.buscarPorId(id));
    }

    @GetMapping("/identificacion/{identificacion}")
    @PreAuthorize("hasAnyRole('ADMIN', 'JEFE_TTHH', 'EMPLEADO_TTHH', 'EMPLEADO')")
    public ResponseEntity<Empleado> getByIdentificacion(@PathVariable String identificacion) {
        return ResponseEntity.ok(service.buscarPorIdentificacion(identificacion));
    }
}