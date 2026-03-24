package com.plataformawebtthh.repository;

import com.plataformawebtthh.model.User;
import com.plataformawebtthh.model.Empleado; // Importante
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByUsername(String username);
    
    // Metodo para verificar si el empleado ya tiene cuenta
    boolean existsByEmpleado(Empleado empleado);
}