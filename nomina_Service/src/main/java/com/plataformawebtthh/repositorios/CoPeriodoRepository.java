/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.CoPeriodo;
import com.plataformawebtthh.common.modelos.jpa.CoPeriodoPK;

/**
 * 
 */
public interface CoPeriodoRepository extends JpaRepository<CoPeriodo, CoPeriodoPK> {

	@Query("""
			SELECT p
			FROM CoPeriodo p
			WHERE p.anioCoper = :anio
			AND p.mesCoper = :mes
			AND p.id.idSicom = :idSicom
			AND p.id.fechaHasta = :fechaHasta
			""")
			Optional<CoPeriodo> obtenerPeriodo(
			        @Param("anio") Integer anio,
			        @Param("mes") Integer mes,
			        @Param("idSicom") Integer idSicom,
			        @Param("fechaHasta") Timestamp fechaHasta);
}
