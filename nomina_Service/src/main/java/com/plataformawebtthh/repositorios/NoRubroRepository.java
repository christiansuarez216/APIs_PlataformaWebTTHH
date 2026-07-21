/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.plataformawebtthh.common.modelos.jpa.NoRubro;
import com.plataformawebtthh.common.modelos.jpa.NoRubroPK;

public interface NoRubroRepository extends JpaRepository<NoRubro, NoRubroPK> {

	@Query("""
			    SELECT r
			    FROM NoRubro r
			    JOIN r.noEstadoRubro e
			    WHERE r.id.fechaHasta = ?1
			      AND e.permiteCalculoNoeru = true
			""")
	List<NoRubro> obtenerRubrosCalculables(Timestamp fechaHasta);

	List<NoRubro> findByIdIdSicomAndIdFechaHasta(Integer idSicom, Timestamp fechaHasta);

	@Query("""
			    select r
			    from NoRubro r
			    where r.id.idSicom = :idSicom
			      and r.id.fechaHasta = :fechaHasta
			    order by r.ordenCalculoNorub
			""")
	List<NoRubro> findByIdIdSicomAndIdFechaHastaOrderByOrdenCalculoNorubAsc(Integer idSicom, Timestamp fechaHasta);

	@Query("""
			    select r
			    from NoRubro r
			    where r.codigoNorub = :codigo
			      and r.id.idSicom = :idSicom
			      and r.id.fechaHasta = :fechaHasta
			""")
	Optional<NoRubro> obtenerPorCodigo(String codigo, Integer idSicom, Timestamp fechaHasta);

}