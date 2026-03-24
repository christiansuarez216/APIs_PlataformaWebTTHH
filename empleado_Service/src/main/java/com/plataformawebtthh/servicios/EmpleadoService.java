package com.plataformawebtthh.servicios;

import com.plataformawebtthh.modelos.Empleado;
import com.plataformawebtthh.repositorios.EmpleadoRepositorio;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import lombok.RequiredArgsConstructor;

import java.util.List;

@Service
@RequiredArgsConstructor
public class EmpleadoService {

    private final EmpleadoRepositorio repo;

    public List<Empleado> listar() {
        return repo.findAll();
    }
    
    public List<Empleado> listarActivos() {
        return repo.findByEstadoTrue();
    }

    @Transactional
    public Empleado guardar(Empleado empleado) {
        // 1. Obtener quien opera (Supervisor)
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        String rolesSupervisor = auth.getAuthorities().toString();

        // 2. Logica de Jerarquia usando el rolAsignado
        if (rolesSupervisor.contains("EMPLEADO_TTHH")) {
            if (!"EMPLEADO".equals(empleado.getRolAsignado())) {
                throw new RuntimeException("No tienes permisos para crear personal administrativo de TTHH.");
            }
        } 
        
        if (rolesSupervisor.contains("JEFE_TTHH")) {
            if ("ADMIN".equals(empleado.getRolAsignado())) {
                throw new RuntimeException("Solo un Administrador puede registrar a otro Administrador.");
            }
        }

        // 3. Validación de duplicados
        if (repo.existsByIdentificacion(empleado.getIdentificacion())) {
            throw new RuntimeException("Ya existe un empleado con la identificación: " + empleado.getIdentificacion());
        }

        return repo.save(empleado);
    }

    public Empleado buscarPorId(Long id) {
        return repo.findById(id)
                .orElseThrow(() -> new RuntimeException("Empleado no encontrado con ID: " + id));
    }

    public Empleado buscarPorIdentificacion(String identificacion) {
        return repo.findByIdentificacion(identificacion)
                .orElseThrow(() -> new RuntimeException("No se encontró el empleado con CI: " + identificacion));
    }
}