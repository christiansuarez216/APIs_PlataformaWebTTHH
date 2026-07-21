/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.plataformawebtthh.common.modelos.jpa.RhIndicadorMensual;
import com.plataformawebtthh.common.modelos.jpa.RhIndicadorMensualPK;

/**
 * 
 */
public interface RhIndicadorMensualRepository extends JpaRepository<RhIndicadorMensual, RhIndicadorMensualPK> {

	@Query(value = "SELECT nextval('seq_rh_indicador_mensual')", nativeQuery = true)
	Long obtenerSiguienteId();

	Optional<RhIndicadorMensual> findTopByOrderByAnioRhindDescMesRhindDesc();
}
