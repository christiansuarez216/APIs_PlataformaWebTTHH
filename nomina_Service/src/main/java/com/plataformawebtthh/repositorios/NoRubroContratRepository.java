/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.NoRubroContrat;
import com.plataformawebtthh.common.modelos.jpa.NoRubroContratPK;

public interface NoRubroContratRepository
        extends JpaRepository<NoRubroContrat, NoRubroContratPK> {


@Query("""
        SELECT r
        FROM NoRubroContrat r
        WHERE r.id.idSicom = :idSicom
        AND r.id.fechaHasta = :fechaHasta
        AND r.rhTipoContrato.id.idRhtco = :idRhtco
    """)
    List<NoRubroContrat> obtenerRubrosContrato(
            @Param("idSicom") Integer idSicom,
            @Param("idRhtco") Integer idRhtco,
            @Param("fechaHasta") Timestamp fechaHasta);


}
