/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.plataformawebtthh.common.modelos.jpa.NoCabRubrFijo;
import com.plataformawebtthh.common.modelos.jpa.NoCabRubrFijoPK;

/**
 * 
 */
public interface NoCabRubrFijoRepository extends JpaRepository<NoCabRubrFijo, NoCabRubrFijoPK> {
	@Query("""
			SELECT COUNT(n) > 0
			FROM NoCabRubrFijo n
			WHERE n.idGecon = :idGecon
			AND n.id.idSicom = :idSicom
			AND n.id.fechaHasta = com.plataformawebtthh.common.utils.CoreUtils.FECHA_MAXIMA
			""")
			boolean existeRubroFijoVigente(
			        Integer idGecon,
			        Integer idSicom);
}
