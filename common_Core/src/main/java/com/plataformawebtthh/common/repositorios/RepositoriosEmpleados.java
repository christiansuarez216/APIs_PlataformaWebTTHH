/**
 * 
 */
package com.plataformawebtthh.common.repositorios;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.GeContacto;
import com.plataformawebtthh.common.modelos.jpa.GeContactoPK;

/**
 * 
 */
public interface RepositoriosEmpleados extends JpaRepository<GeContacto, GeContactoPK> {

	@Query("SELECT e FROM GeContacto e " +
	           "WHERE e.id.idGecon = :idGecon " +
	           "AND e.id.idSicom = :idSicom " +
	           "AND e.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	    Optional<GeContacto> EmpleadobyId(@Param("idGecon") Integer idGecon, 
	                                      @Param("idSicom") Integer idSicom);
}
