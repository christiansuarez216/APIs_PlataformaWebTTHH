/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.plataformawebtthh.common.modelos.jpa.GeContacto;
import com.plataformawebtthh.common.modelos.jpa.GeContactoPK;
import com.plataformawebtthh.common.repositorios.RepositorioSecuencias;
import com.plataformawebtthh.dto.Response.EmpleadoResponse;

/**
 * 
 */
@Repository
public interface EmpleadoRepository extends JpaRepository<GeContacto, GeContactoPK>, RepositorioSecuencias<GeContacto, GeContactoPK> {
	/**
     * Lista para el panel izquierdo: Empleados vigentes por compañía.
     * Usamos el constructor de DTO directamente en la query para optimizar memoria.
     */
	@Query("SELECT new com.plataformawebtthh.dto.Response.EmpleadoResponse(" +
		       "e.id.idGecon, e.id.idSicom, e.identificacGecon, e.nombrComplGecon, " +
		       "e.rhCargo.nombreRhcar, e.rhEstrucOrgani.nombreRheor, 'ACTIVO', e.fechaIngreGecon, e.fotoGecon) " +
		       "FROM GeContacto e " +
		       "WHERE e.id.idSicom = :idSicom " +
		       "AND e.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp) " +
		       "ORDER BY e.nombrComplGecon ASC")
    List<EmpleadoResponse> findActiveListByCompania(@Param("idSicom") Integer idSicom);

    /**
     * Busca el detalle completo del empleado seleccionado (Vigente).
     */
    @Query("SELECT e FROM GeContacto e " +
           "WHERE e.id.idGecon = :idGecon " +
           "AND e.id.idSicom = :idSicom " +
           "AND e.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
    Optional<GeContacto> findVigenteById(@Param("idGecon") Integer idGecon, 
                                         @Param("idSicom") Integer idSicom);

    /**
     * Verifica si ya existe una identificación activa en la compañía.
     */
    @Query("SELECT COUNT(e) > 0 FROM GeContacto e " +
           "WHERE e.identificacGecon = :identificacion " +
           "AND e.id.idSicom = :idSicom " +
           "AND e.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
    boolean existsByIdentificacionVigente(@Param("identificacion") String identificacion, 
                                          @Param("idSicom") Integer idSicom);
    
    /**
     * Busca el detalle de una identificación activa en la compañía.
     */
    @Query("SELECT e FROM GeContacto e " +
           "WHERE e.identificacGecon = :identificacion " +
           "AND e.id.idSicom = :idSicom " +
           "AND e.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
    Optional<GeContacto> findByIdentificacionVigente(@Param("identificacion") String identificacion, 
                                          			 @Param("idSicom") Integer idSicom);
}
