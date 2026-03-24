package com.plataformawebtthh.repositorios;

import com.plataformawebtthh.modelos.Empleado;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

public interface EmpleadoRepositorio extends JpaRepository<Empleado, Long> {
	Optional<Empleado> findByIdentificacion(String identificacion);
    List<Empleado> findByEstadoTrue();
    boolean existsByIdentificacion(String identificacion);
}