/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.plataformawebtthh.common.modelos.jpa.CoPlanCuenta;
import com.plataformawebtthh.common.modelos.jpa.CoPlanCuentaPK;

/**
 * 
 */
public interface CoPlanCuentaRepository extends JpaRepository<CoPlanCuenta, CoPlanCuentaPK> {

	Optional<CoPlanCuenta> findByIdIdCopcuAndIdIdSicomAndIdFechaHasta(Long idCopcu, Integer idSicom,
			Timestamp fechaHasta);
}
