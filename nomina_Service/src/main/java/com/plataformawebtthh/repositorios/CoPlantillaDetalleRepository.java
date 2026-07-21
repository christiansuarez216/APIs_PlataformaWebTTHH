/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.CoPlantillaDetalle;
import com.plataformawebtthh.common.modelos.jpa.CoPlantillaDetallePK;

/**
 * 
 */
public interface CoPlantillaDetalleRepository extends JpaRepository<CoPlantillaDetalle, CoPlantillaDetallePK> {

	@Query("""
			SELECT p
			FROM CoPlantillaDetalle p
			WHERE p.idNorub = :idNorub
			AND p.id.idSicom = :idSicom
			AND p.id.fechaHasta = :fechaHasta
			""")
	Optional<CoPlantillaDetalle> obtenerPorRubro(@Param("idNorub") Integer idNorub, @Param("idSicom") Integer idSicom,
			@Param("fechaHasta") Timestamp fechaHasta);
}
