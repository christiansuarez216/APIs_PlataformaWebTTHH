/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.NoAcumuladoProvision;
import com.plataformawebtthh.common.modelos.jpa.NoAcumuladoProvisionPK;

public interface NoAcumuladoProvisionRepository extends JpaRepository<NoAcumuladoProvision, NoAcumuladoProvisionPK> {

	@Query("""
			SELECT a
			FROM NoAcumuladoProvision a
			WHERE a.idGecon = :idGecon
			AND a.anioNoacp = :anio
			AND a.id.idSicom = :idSicom
			AND a.id.fechaHasta = :fechaHasta
			""")
	Optional<NoAcumuladoProvision> obtenerVigente(@Param("idGecon") Integer idGecon, @Param("anio") Integer anio,
			@Param("idSicom") Integer idSicom, @Param("fechaHasta") Timestamp fechaHasta);

	@Query(value = "SELECT nextval('seq_no_acumulado_provision')", nativeQuery = true)
	Long obtenerSiguienteId();
}
