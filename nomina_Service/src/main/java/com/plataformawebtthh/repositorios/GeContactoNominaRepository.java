/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.GeContacto;
import com.plataformawebtthh.common.modelos.jpa.GeContactoPK;

public interface GeContactoNominaRepository
        extends JpaRepository<GeContacto, GeContactoPK> {

    @Query("""
        SELECT g
        FROM GeContacto g
        INNER JOIN g.rhEstadoEmplea e
        WHERE g.id.idSicom = :idSicom
        AND g.id.fechaHasta = :fechaHasta
        AND e.generaNominaRheem = true
    """)
    List<GeContacto> obtenerEmpleadosNomina(
            @Param("idSicom") Integer idSicom,
            @Param("fechaHasta") Timestamp fechaHasta);

}