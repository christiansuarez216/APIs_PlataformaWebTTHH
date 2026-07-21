/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRolPK;

public interface NoCabeceraRolRepository extends JpaRepository<NoCabeceraRol, NoCabeceraRolPK> {

	Optional<NoCabeceraRol> findByIdIdNocroAndIdIdSicomAndIdFechaHasta(Long idNocro, Integer idSicom,
			Timestamp fechaHasta);

	@Query(value = "SELECT nextval('seq_no_cabecera_rol')", nativeQuery = true)
	Long obtenerSiguienteId();

	List<NoCabeceraRol> findByIdIdSicomAndIdFechaHastaOrderByIdIdNocroDesc(Integer idSicom, Timestamp fechaHasta);

}
