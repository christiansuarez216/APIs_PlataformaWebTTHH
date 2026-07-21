/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.AsDetResuAsi;
import com.plataformawebtthh.common.modelos.jpa.AsDetResuAsiPK;

public interface AsDetResuAsiRepository extends JpaRepository<AsDetResuAsi, AsDetResuAsiPK> {

	@Query("""
			SELECT a
			FROM AsDetResuAsi a
			WHERE a.id.idSicom = :idSicom
			AND a.id.fechaHasta = :fechaHasta
			AND COALESCE(a.procesadoAsrai,false)=false
			""")
	List<AsDetResuAsi> obtenerPendientesNomina(Integer idSicom, Timestamp fechaHasta);

	@Modifying
	@Query("""
			UPDATE AsDetResuAsi a
			SET a.procesadoAsrai = true,
			    a.idNocroAsrai = :idNocro,
			    a.fechaProcesoNomina = CURRENT_TIMESTAMP
			WHERE a.idGecon = :idGecon
			AND a.id.idSicom = :idSicom
			AND a.id.fechaHasta = :fechaHasta
			AND COALESCE(a.procesadoAsrai,false)=false
			""")
	int marcarProcesadoEmpleado(Integer idGecon, Integer idSicom, Long idNocro, Timestamp fechaHasta);
}