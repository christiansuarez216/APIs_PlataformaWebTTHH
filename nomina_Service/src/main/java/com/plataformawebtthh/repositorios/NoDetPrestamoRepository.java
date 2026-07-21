/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.time.LocalDate;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamoPK;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolEmpl;

public interface NoDetPrestamoRepository extends JpaRepository<NoDetPrestamo, NoDetPrestamoPK> {

	@Query("""
			    SELECT d
			    FROM NoDetPrestamo d
			        JOIN d.noCabPrestamo c
			    WHERE c.idGecon = :idGecon
			      AND c.id.idSicom = :idSicom
			      AND d.id.fechaHasta = :fechaHasta
			      AND d.fechaPagoNodpr IS NULL
			""")
	List<NoDetPrestamo> obtenerCuotasPendientesEmpleado(@Param("idGecon") Integer idGecon,
			@Param("idSicom") Integer idSicom, @Param("fechaHasta") Timestamp fechaHasta);

	@Query("""
			SELECT d
			FROM NoDetPrestamo d
			JOIN d.noCabPrestamo c
			WHERE c.idGecon = :idGecon
			AND c.id.idSicom = :idSicom
			AND d.id.fechaHasta = :fechaHasta
			AND d.fechaPagoNodpr IS NULL
			AND d.fechaVencimientoNodpr <= :fechaProceso
			""")
	List<NoDetPrestamo> obtenerCuotasProcesar(@Param("idGecon") Integer idGecon, @Param("idSicom") Integer idSicom,
			@Param("fechaProceso") LocalDate fechaProceso, @Param("fechaHasta") Timestamp fechaHasta);

	
}