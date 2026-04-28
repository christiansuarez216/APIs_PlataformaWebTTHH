package com.plataformawebtthh.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import com.plataformawebtthh.common.modelos.jpa.SiUsuario;
import com.plataformawebtthh.common.modelos.jpa.SiUsuarioPK;
import com.plataformawebtthh.common.repositorios.RepositorioSecuencias;

import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<SiUsuario, SiUsuarioPK>, RepositorioSecuencias<SiUsuario, SiUsuarioPK> {

    /**
     * LOGIN: Busca usuario activo por username. 
     * Importante: Traemos el perfil (JOIN FETCH) para evitar LazyInitializationException en el filtro de seguridad.
     */
    @Query("SELECT u FROM SiUsuario u JOIN FETCH u.siPerfil WHERE u.usernameSiusu = :username " +
           "AND u.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp) AND u.estadoSiusu = 1")
    Optional<SiUsuario> findActiveByUsername(@Param("username") String username);

    /**
     * OLVIDO CONTRASEÑA: Busca por token de recuperación vigente.
     */
    @Query("SELECT u FROM SiUsuario u WHERE u.tokenRecuperaSiusu = :token " +
           "AND u.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
    Optional<SiUsuario> findActiveByTokenRecupera(@Param("token") String token);

    /**
     * REGISTRO: Evita duplicidad de usuarios para un mismo empleado.
     */
    /*@Query("SELECT u FROM SiUsuario u WHERE u.idGefpg = :idGecon " + 
           "AND u.id.fechaHasta = '2999-12-31 23:59:59'")
    Optional<SiUsuario> findByEmpleadoIdVigente(@Param("idGecon") Integer idGecon);*/

    @Query("SELECT COUNT(u) > 0 FROM SiUsuario u WHERE u.usernameSiusu = :username " +
           "AND u.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
    boolean existsActiveByUsername(@Param("username") String username);
}