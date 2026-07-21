/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.plataformawebtthh.common.modelos.jpa.RhAusentismo;
import com.plataformawebtthh.common.modelos.jpa.RhAusentismoPK;
import com.plataformawebtthh.common.repositorios.RepositorioSecuencias;

@Repository
public interface AusentismoRepositorio
		extends JpaRepository<RhAusentismo, RhAusentismoPK>, RepositorioSecuencias<RhAusentismo, RhAusentismoPK> {

	// Buscar todos los ausentismos de un empleado específico
	List<RhAusentismo> findByIdGecon(Integer idGecon);

	// Buscar por estado (Ej: traer todos los pendientes)
	List<RhAusentismo> findByEstadoRhaus(String estado);

	// Query personalizada para traer el historial con JOIN FETCH para optimizar
	@Query("SELECT a FROM RhAusentismo a JOIN FETCH a.rhDetallAusents WHERE a.idGecon = :idGecon")
	List<RhAusentismo> findHistorialCompletoPorEmpleado(@Param("idGecon") Integer idGecon);

	@Query("SELECT a FROM RhAusentismo a WHERE a.id.idSicom = :idSicom AND a.idSisuc = :idSisuc AND a.id.fechaHasta = :fechaEterna")
	List<RhAusentismo> findAllVigentes(@Param("idSicom") Integer idSicom, @Param("idSisuc") Integer idSisuc,
			@Param("fechaEterna") Timestamp fechaEterna);

	@Query("SELECT SUM(d.cantidadRhdau) FROM RhDetallAusent d " + "JOIN d.rhAusentismo a "
			+ "WHERE a.idGecon = :idGecon " + "AND a.id.idSicom = :idSicom " + "AND a.idRhmau = :idMotivoVacaciones "
			+ "AND a.estadoRhaus = 'APR'")
	BigDecimal sumarDiasVacacionesUsados(@Param("idGecon") Integer idGecon, @Param("idSicom") Integer idSicom,
			@Param("idMotivoVacaciones") Integer idMotivoVacaciones);

	// Método para buscar la versión activa/vigente de un ausentismo específico
	@Query("SELECT a FROM RhAusentismo a " + "WHERE a.id.idRhaus = :idRhaus " + "AND a.id.idSicom = :idSicom "
			+ "AND a.id.fechaHasta = :fechaEterna")
	Optional<RhAusentismo> findActivaEspecifica(@Param("idRhaus") Long idRhaus, @Param("idSicom") Integer idSicom,
			@Param("fechaEterna") Timestamp fechaEterna);
}
