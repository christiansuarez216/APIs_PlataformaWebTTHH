/**
 * 
 */
package com.plataformawebtthh.repositorios;

/**
 * 
 */
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamoPK;
import com.plataformawebtthh.common.repositorios.RepositorioSecuencias;
import com.plataformawebtthh.dto.response.CuotaPrestamoResponse;

public interface CuotaPrestamoRepositorio extends
        JpaRepository<NoDetPrestamo, NoDetPrestamoPK>,
        RepositorioSecuencias<NoDetPrestamo, NoDetPrestamoPK> {
	
	@Query("""
		    SELECT new com.plataformawebtthh.dto.response.CuotaPrestamoResponse(
		        c.id.idNodpr,
		        c.numeroCuotaNodpr,
		        c.fechaVencimientoNodpr,
		        c.valorCuotaNodpr,
		        c.saldoNodpr,
		        c.estadoNodpr,
		        c.observacionNodpr,
		        c.fechaPagoNodpr,
		        c.valorPagadoNodpr
		    )
		    FROM NoDetPrestamo c
		    WHERE c.idNocpr = :idPrestamo
		    AND c.id.idSicom = :idSicom
		    AND c.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)
		    ORDER BY c.numeroCuotaNodpr
		""")
    List<CuotaPrestamoResponse> findCuotasPrestamo(
            @Param("idPrestamo") Long idPrestamo,
            @Param("idSicom") Integer idSicom);

    @Query("""
        SELECT c
        FROM NoDetPrestamo c
        WHERE c.id.idNodpr = :idCuota
        AND c.id.idSicom = :idSicom
        AND c.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)
    """)
    Optional<NoDetPrestamo> findCuotaVigente(
            @Param("idCuota") Long idCuota,
            @Param("idSicom") Integer idSicom);

    @Query("""
        SELECT c
        FROM NoDetPrestamo c
        WHERE c.idNocpr = :idPrestamo
        AND c.estadoNodpr IN ('PEN','PAR','VEN')
        AND c.id.idSicom = :idSicom
        AND c.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)
        ORDER BY c.numeroCuotaNodpr
    """)
    List<NoDetPrestamo> findCuotasPendientes(
            @Param("idPrestamo") Long idPrestamo,
            @Param("idSicom") Integer idSicom);

    @Query("""
        SELECT COUNT(c)
        FROM NoDetPrestamo c
        WHERE c.idNocpr = :idPrestamo
        AND c.estadoNodpr <> 'PAG'
        AND c.id.idSicom = :idSicom
        AND c.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)
    """)
    Long countPendientes(
            @Param("idPrestamo") Long idPrestamo,
            @Param("idSicom") Integer idSicom);
    
    @Query("""
    	    SELECT COALESCE(SUM(c.saldoNodpr),0)
    	    FROM NoDetPrestamo c
    	    WHERE c.idNocpr = :idPrestamo
    	    AND c.id.idSicom = :idSicom
    	    AND c.id.fechaHasta =
    	        CAST('2999-12-31 23:59:59' AS timestamp)
    	""")
    	BigDecimal sumSaldoPrestamo(
    	        @Param("idPrestamo") Long idPrestamo,
    	        @Param("idSicom") Integer idSicom);
    
    @Query("""
    	    SELECT c
    	    FROM NoDetPrestamo c
    	    WHERE c.noCabPrestamo.idGecon = :idGecon
    	    AND c.estadoNodpr IN ('PEN','PAR','VEN')
    	    AND c.id.idSicom = :idSicom
    	    AND c.id.fechaHasta =
    	        CAST('2999-12-31 23:59:59' AS timestamp)
    	    ORDER BY c.fechaVencimientoNodpr,
    	             c.numeroCuotaNodpr
    	""")
    	List<NoDetPrestamo> findCuotasDescontables(
    	        @Param("idGecon") Integer idGecon,
    	        @Param("idSicom") Integer idSicom);
    
    @Query("""
    	    SELECT c
    	    FROM NoDetPrestamo c
    	    WHERE c.estadoNodpr = 'PEN'
    	    AND c.fechaVencimientoNodpr < :fechaActual
    	    AND c.id.fechaHasta =
    	        CAST('2999-12-31 23:59:59' AS timestamp)
    	""")
    	List<NoDetPrestamo> findCuotasVencidas(
    	        @Param("fechaActual") LocalDate fechaActual);
    
    @Query("""
    	    SELECT c
    	    FROM NoDetPrestamo c
    	    WHERE c.estadoNodpr IN ('PEN','PAR')
    	    AND c.fechaVencimientoNodpr
    	        BETWEEN :desde AND :hasta
    	    AND c.id.fechaHasta =
    	        CAST('2999-12-31 23:59:59' AS timestamp)
    	""")
    	List<NoDetPrestamo> findProximasVencer(
    	        @Param("desde") LocalDate desde,
    	        @Param("hasta") LocalDate hasta);
    
    @Query("""
    	    SELECT COUNT(c)
    	    FROM NoDetPrestamo c
    	    WHERE c.idNocpr = :idPrestamo
    	    AND c.id.fechaHasta =
    	        CAST('2999-12-31 23:59:59' AS timestamp)
    	""")
    	Long countByIdNocpr(
    	        @Param("idPrestamo") Long idPrestamo);
}