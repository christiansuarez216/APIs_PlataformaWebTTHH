/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.plataformawebtthh.common.modelos.jpa.RhRentaAcumulada;
import com.plataformawebtthh.common.modelos.jpa.RhRentaAcumuladaPK;

/**
 * 
 */
public interface RhRentaAcumuladaRepository extends JpaRepository<RhRentaAcumulada, RhRentaAcumuladaPK> {

	@Query("""
			    SELECT r
			    FROM RhRentaAcumulada r
			    WHERE r.idGecon = :idGecon
			    AND r.anioRhrac = :anio
			    AND r.id.idSicom = :idSicom
			    AND r.id.fechaHasta = :fechaHasta
			""")
	Optional<RhRentaAcumulada> obtenerVigente(Integer idGecon, Integer anio, Integer idSicom, Timestamp fechaHasta);

	@Query(value = "SELECT nextval('seq_rh_renta_acumulada')", nativeQuery = true)
	Long obtenerSiguienteId();
}
