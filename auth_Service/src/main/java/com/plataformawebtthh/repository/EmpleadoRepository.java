package com.plataformawebtthh.repository;

import com.plataformawebtthh.model.Empleado;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface EmpleadoRepository extends JpaRepository<Empleado, Long> {
    
    // Buscar por el numero de cedula
    Optional<Empleado> findByIdentificacion(String identificacion);

    // Verificar si ya existe alguien con esa identificacion
    boolean existsByIdentificacion(String identificacion);
}