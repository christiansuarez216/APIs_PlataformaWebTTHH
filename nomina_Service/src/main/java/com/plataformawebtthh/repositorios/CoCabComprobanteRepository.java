/**
 * 
 */
package com.plataformawebtthh.repositorios;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.plataformawebtthh.common.modelos.jpa.CoCabComprobante;
import com.plataformawebtthh.common.modelos.jpa.CoCabComprobantePK;

/**
 * 
 */
public interface CoCabComprobanteRepository extends JpaRepository<CoCabComprobante, CoCabComprobantePK> {

	@Query(value = "SELECT nextval('seq_co_cab_comprobante')", nativeQuery = true)
	Long obtenerSiguienteId();
}
