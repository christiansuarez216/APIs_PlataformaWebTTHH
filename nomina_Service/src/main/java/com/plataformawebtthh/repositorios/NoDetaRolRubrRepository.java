/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.NoDetaRolRubr;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolRubrPK;
import com.plataformawebtthh.common.repositorios.RepositorioSecuencias;

public interface NoDetaRolRubrRepository
		extends JpaRepository<NoDetaRolRubr, NoDetaRolRubrPK>, RepositorioSecuencias<NoDetaRolRubr, NoDetaRolRubrPK> {

	List<NoDetaRolRubr> findByIdNodreAndIdIdSicomAndIdFechaHasta(Long idNodre, Integer idSicom, Timestamp fechaHasta);

	void deleteByIdNodreAndIdIdSicomAndIdFechaHasta(Long idNodre, Integer idSicom, Timestamp fechaHasta);

	@Query("""
			SELECT r
			FROM NoDetaRolRubr r
			WHERE r.id.idSicom = :idSicom
			AND r.id.fechaHasta = :fechaHasta
			AND r.noDetaRolEmpl.idNocro = :idNocro
			""")
	List<NoDetaRolRubr> obtenerRubrosRol(@Param("idNocro") Long idNocro, @Param("idSicom") Integer idSicom,
			@Param("fechaHasta") Timestamp fechaHasta);

	List<NoDetaRolRubr> findByIdNodreAndIdIdSicomAndIdFechaHastaOrderByOrdenNodrr(Long idNodre, Integer idSicom,
			Timestamp fechaHasta);

}