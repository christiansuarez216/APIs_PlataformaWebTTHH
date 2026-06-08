/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.plataformawebtthh.common.modelos.jpa.AsAsistencia;
import com.plataformawebtthh.common.modelos.jpa.AsAsistenciaPK;
import com.plataformawebtthh.common.repositorios.RepositorioSecuencias;

/**
 * 
 */
@Repository
public interface ControlAsistenciasRepositorio extends JpaRepository<AsAsistencia, AsAsistenciaPK>, RepositorioSecuencias<AsAsistencia, AsAsistenciaPK> {
	/**
     * Recupera las marcaciones vigentes filtradas por compañía y rango de fechas para la grilla principal.
     * Realiza JOIN FETCH en GeContacto para traer el nombre del empleado eficientemente en una sola consulta.
     */
    @Query("SELECT a FROM AsAsistencia a LEFT JOIN FETCH a.geContacto " +
           "WHERE a.id.idSicom = :idSicom " +
           "AND a.id.fechaHasta = :fechaEterna " +
           "AND a.fechaAsasi BETWEEN :fechaInicio AND :fechaFin " +
           "ORDER BY a.id.idAsasi ASC")
    List<AsAsistencia> findMarcacionesVigentesDashboard(
            @Param("idSicom") Integer idSicom, 
            @Param("fechaInicio") LocalDate fechaInicio, 
            @Param("fechaFin") LocalDate fechaFin,
            @Param("fechaEterna") Timestamp fechaEterna);

    /**
     * Busca una marcación activa específica usando sus identificadores de negocio corporativos.
     */
    @Query("SELECT a FROM AsAsistencia a WHERE a.id.idAsasi = :idAsasi " +
           "AND a.id.idSicom = :idSicom AND a.id.fechaHasta = :fechaEterna")
    Optional<AsAsistencia> findActivaEspecifica(
            @Param("idAsasi") Integer idAsasi, 
            @Param("idSicom") Integer idSicom, 
            @Param("fechaEterna") Timestamp fechaEterna);

}
