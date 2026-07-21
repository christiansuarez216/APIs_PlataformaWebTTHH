package com.plataformawebtthh.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import com.plataformawebtthh.common.modelos.jpa.GeContacto;
import com.plataformawebtthh.common.modelos.jpa.GeContactoPK;
import java.util.Optional;

@Repository
public interface EmpleadoRepository extends JpaRepository<GeContacto, GeContactoPK> {
    
    /**
     * Busca por identificación (Cédula) VIGENTE.
     */
    @Query("SELECT e FROM GeContacto e WHERE e.identificacGecon = :identificacion " +
           "AND e.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
    Optional<GeContacto> findActiveByIdentificacion(@Param("identificacion") String identificacion);

    /**
     * Busca por el ID secuencial (id_gecon) que está dentro de la PK, pero versión vigente.
     */
    @Query("SELECT e FROM GeContacto e WHERE e.id.idGecon = :idGecon " +
           "AND e.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
    Optional<GeContacto> findActiveByIdGecon(@Param("idGecon") Integer idGecon);

    @Query("SELECT COUNT(e) > 0 FROM GeContacto e WHERE e.identificacGecon = :identificacion " +
           "AND e.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
    boolean existsActiveByIdentificacion(@Param("identificacion") String identificacion);
    
    @Query("SELECT e FROM GeContacto e WHERE e.idSiusu = :idSiusu " +
            "AND e.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
    Optional<GeContacto> findActiveByIdUsuario(@Param("idSiusu") Integer idSiusu);
}