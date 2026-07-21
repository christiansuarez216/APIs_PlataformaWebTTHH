/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.Date;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.RhAusentismo;
import com.plataformawebtthh.common.modelos.jpa.RhAusentismoPK;

public interface RhAusentismoRepository
        extends JpaRepository<RhAusentismo, RhAusentismoPK> {


	@Query("""
        SELECT a
        FROM RhAusentismo a
        WHERE a.idGecon = :idGecon
        AND a.id.idSicom = :idSicom
        AND a.id.fechaHasta = :fechaHasta
        AND a.fechaIniciRhaus <= :fechaFin
        AND a.fechaFinalRhaus >= :fechaInicio
    """)
    List<RhAusentismo> obtenerAusentismosPeriodo(
            @Param("idGecon") Integer idGecon,
            @Param("idSicom") Integer idSicom,
            @Param("fechaInicio") Date fechaInicio,
            @Param("fechaFin") Date fechaFin,
            @Param("fechaHasta") Timestamp fechaHasta);

	@Query("""
		    SELECT a
		    FROM RhAusentismo a
		    WHERE a.id.idSicom = :idSicom
		    AND a.id.fechaHasta = :fechaHasta
		    AND COALESCE(a.procesadoRhaus,false)=false
		    AND a.estadoRhaus='APR'
		    AND a.fechaIniciRhaus <= :fechaFin
		    AND a.fechaFinalRhaus >= :fechaInicio
		""")
		List<RhAusentismo> obtenerPendientesNomina(
		        Integer idSicom,
		        Date fechaInicio,
		        Date fechaFin,
		        Timestamp fechaHasta);
	
	@Modifying
	@Query("""
	    update RhAusentismo a
	       set a.procesadoRhaus = true,
	           a.idNocroProceso = :idNocro
	     where a.id.idRhaus = :idRhaus
	       and a.id.fechaHasta = :fechaHasta
	""")
	void marcarProcesado(
	        Long idRhaus,
	        Long idNocro,
	        Timestamp fechaHasta);
}