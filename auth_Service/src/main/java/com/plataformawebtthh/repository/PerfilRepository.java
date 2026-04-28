package com.plataformawebtthh.repository;

import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import com.plataformawebtthh.common.modelos.jpa.SiPerfil;
import com.plataformawebtthh.common.modelos.jpa.SiPerfilPK;

@Repository
public interface PerfilRepository extends JpaRepository<SiPerfil, SiPerfilPK> {
    
    /**
     * Busca un perfil por nombre asegurando que sea la versión vigente (2999).
     */
    @Query("SELECT p FROM SiPerfil p WHERE p.nombreSiper = :nombre " +
           "AND p.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
    Optional<SiPerfil> findActiveByNombre(@Param("nombre") String nombre);
}