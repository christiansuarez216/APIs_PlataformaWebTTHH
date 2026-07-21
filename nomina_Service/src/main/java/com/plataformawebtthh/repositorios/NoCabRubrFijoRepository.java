/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.NoCabRubrFijo;
import com.plataformawebtthh.common.modelos.jpa.NoCabRubrFijoPK;

public interface NoCabRubrFijoRepository
        extends JpaRepository<NoCabRubrFijo, NoCabRubrFijoPK> {

    @Query("""
        SELECT c
        FROM NoCabRubrFijo c
        WHERE c.idGecon = :idGecon
        AND c.id.idSicom = :idSicom
        AND c.id.fechaHasta = :fechaHasta
    """)
    List<NoCabRubrFijo> obtenerRubrosFijosEmpleado(
            @Param("idGecon") Integer idGecon,
            @Param("idSicom") Integer idSicom,
            @Param("fechaHasta") Timestamp fechaHasta);

}
