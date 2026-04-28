package com.plataformawebtthh.common.repositorios;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.plataformawebtthh.common.modelos.jpa.SiUsuario;
import com.plataformawebtthh.common.modelos.jpa.SiUsuarioPK;

@Repository
public interface RepositoriosGenerales extends JpaRepository<SiUsuario, SiUsuarioPK> {
	/**
     * Busca el usuario vigente. Usamos u.id.fechaHasta para acceder al campo dentro de la @EmbeddedId.
     */
    @Query("SELECT u FROM SiUsuario u WHERE u.usernameSiusu = :username " +
    	   "AND u.id.idSicom = :cpersonacompania " +
           "AND u.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
    Optional<SiUsuario> findByUsernameCia(@Param("username") String username,
    		@Param("cpersonacompania") Long cpersonacompania);
}
