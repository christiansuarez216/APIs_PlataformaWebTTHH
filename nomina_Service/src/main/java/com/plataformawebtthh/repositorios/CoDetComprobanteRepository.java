/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.plataformawebtthh.common.modelos.jpa.CoDetComprobante;
import com.plataformawebtthh.common.modelos.jpa.CoDetComprobantePK;

/**
 * 
 */
public interface CoDetComprobanteRepository extends JpaRepository<CoDetComprobante, CoDetComprobantePK> {

	@Query(value = "SELECT nextval('seq_co_det_comprobante')", nativeQuery = true)
	Long obtenerSiguienteId();

	List<CoDetComprobante> findByIdCocomAndIdIdSicomAndIdFechaHasta(Long idCocom, Integer idSicom,
			Timestamp fechaHasta);
}
