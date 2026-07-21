/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.NoDetRubrFijo;
import com.plataformawebtthh.common.modelos.jpa.NoDetRubrFijoPK;

public interface NoDetRubrFijoRepository
        extends JpaRepository<NoDetRubrFijo, NoDetRubrFijoPK> {

    List<NoDetRubrFijo>
    findByIdIdSicomAndIdFechaHasta(
            Integer idSicom,
            Timestamp fechaHasta);

    @Query("""
        SELECT d
        FROM NoDetRubrFijo d
        WHERE d.idSisuc = :idSisuc
          AND d.id.idSicom = :idSicom
          AND d.id.fechaHasta = :fechaHasta
          AND d.idNocrf = :idNocrf
    """)
    List<NoDetRubrFijo> obtenerRubrosFijos(
            @Param("idSisuc") Integer idSisuc,
            @Param("idSicom") Integer idSicom,
            @Param("idNocrf") Long idNocrf,
            @Param("fechaHasta") Timestamp fechaHasta);

}