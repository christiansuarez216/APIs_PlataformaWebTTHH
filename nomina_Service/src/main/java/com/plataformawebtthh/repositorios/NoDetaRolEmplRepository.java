/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.plataformawebtthh.common.modelos.jpa.NoDetaRolEmpl;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolEmplPK;
import com.plataformawebtthh.common.repositorios.RepositorioSecuencias;

public interface NoDetaRolEmplRepository
		extends JpaRepository<NoDetaRolEmpl, NoDetaRolEmplPK>, RepositorioSecuencias<NoDetaRolEmpl, NoDetaRolEmplPK> {

	List<NoDetaRolEmpl> findByIdNocroAndIdIdSicomAndIdFechaHasta(Long idNocro, Integer idSicom, Timestamp fechaHasta);

	void deleteByIdNocroAndIdIdSicomAndIdFechaHasta(Long idNocro, Integer idSicom, Timestamp fechaHasta);

	@Query("""
			SELECT d
			FROM NoDetaRolEmpl d
			WHERE d.idNocro = :idNocro
			AND d.id.idSicom = :idSicom
			AND d.id.fechaHasta = :fechaHasta
			""")
	List<NoDetaRolEmpl> obtenerEmpleadosRol(Long idNocro, Integer idSicom, Timestamp fechaHasta);
}