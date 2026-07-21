/**
 * 
 */
package com.plataformawebtthh.repositorios;

/**
 * 
 */
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.NoCabPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoCabPrestamoPK;
import com.plataformawebtthh.common.repositorios.RepositorioSecuencias;
import com.plataformawebtthh.dto.response.PrestamoResponse;

public interface PrestamoRepositorio extends
        JpaRepository<NoCabPrestamo, NoCabPrestamoPK>,
        RepositorioSecuencias<NoCabPrestamo, NoCabPrestamoPK> {

    /**
     * Lista general de préstamos.
     */
    @Query("""
        SELECT new com.plataformawebtthh.dto.response.PrestamoResponse(
            p.id.idNocpr,
            p.idGecon,
            p.geContacto.identificacGecon,
            p.geContacto.nombrComplGecon,
            p.valorPrestamoNocpr,
            p.saldoPendienteNocpr,
            p.numeroCuotasNocpr,
            p.estadoNocpr,
            p.fechaPrestamoNocpr, 
            p.estadoAprobacionNocpr
        )
        FROM NoCabPrestamo p
        WHERE p.id.idSicom = :idSicom
        AND p.id.fechaHasta =
            CAST('2999-12-31 23:59:59' AS timestamp)
        ORDER BY p.fechaPrestamoNocpr DESC
    """)
    List<PrestamoResponse> findPrestamosActivos(
            @Param("idSicom") Integer idSicom);

    /**
     * Préstamo vigente.
     */
    @Query("""
        SELECT p
        FROM NoCabPrestamo p
        WHERE p.id.idNocpr = :idPrestamo
        AND p.id.idSicom = :idSicom
        AND p.id.fechaHasta =
            CAST('2999-12-31 23:59:59' AS timestamp)
    """)
    Optional<NoCabPrestamo> findPrestamoVigente(
            @Param("idPrestamo") Long idPrestamo,
            @Param("idSicom") Integer idSicom);

    /**
     * Lista préstamos por empleado.
     */
    @Query("""
        SELECT new com.plataformawebtthh.dto.response.PrestamoResponse(
            p.id.idNocpr,
            p.idGecon,
            p.geContacto.identificacGecon,
            p.geContacto.nombrComplGecon,
            p.valorPrestamoNocpr,
            p.saldoPendienteNocpr,
            p.numeroCuotasNocpr,
            p.estadoNocpr,
            p.fechaPrestamoNocpr,
            p.estadoAprobacionNocpr
        )
        FROM NoCabPrestamo p
        WHERE p.idGecon = :idGecon
        AND p.id.idSicom = :idSicom
        AND p.id.fechaHasta =
            CAST('2999-12-31 23:59:59' AS timestamp)
        ORDER BY p.fechaPrestamoNocpr DESC
    """)
    List<PrestamoResponse> findPrestamosEmpleado(
            @Param("idGecon") Integer idGecon,
            @Param("idSicom") Integer idSicom);

    /**
     * Validar préstamo activo.
     */
    @Query("""
        SELECT COUNT(p) > 0
        FROM NoCabPrestamo p
        WHERE p.idGecon = :idGecon
        AND p.estadoNocpr = 'ACT'
        AND p.id.idSicom = :idSicom
        AND p.id.fechaHasta =
            CAST('2999-12-31 23:59:59' AS timestamp)
    """)
    boolean existePrestamoActivo(
            @Param("idGecon") Integer idGecon,
            @Param("idSicom") Integer idSicom);

    /**
     * Utilizado por liquidaciones.
     */
    @Query("""
        SELECT p
        FROM NoCabPrestamo p
        WHERE p.idGecon = :idGecon
        AND p.estadoNocpr = 'ACT'
        AND p.id.idSicom = :idSicom
        AND p.id.fechaHasta =
            CAST('2999-12-31 23:59:59' AS timestamp)
    """)
    List<NoCabPrestamo> findPrestamosActivosEmpleado(
            @Param("idGecon") Integer idGecon,
            @Param("idSicom") Integer idSicom);
    
    
}
