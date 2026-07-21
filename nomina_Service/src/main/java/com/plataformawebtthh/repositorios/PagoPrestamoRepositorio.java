/**
 * 
 */
package com.plataformawebtthh.repositorios;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.NoPagoPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoPagoPrestamoPK;
import com.plataformawebtthh.common.repositorios.RepositorioSecuencias;

public interface PagoPrestamoRepositorio extends
        JpaRepository<NoPagoPrestamo, NoPagoPrestamoPK>,
        RepositorioSecuencias<NoPagoPrestamo, NoPagoPrestamoPK> {

    @Query("""
        SELECT p
        FROM NoPagoPrestamo p
        WHERE p.idNodpr = :idCuota
        AND p.id.idSicom = :idSicom
        AND p.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)
        ORDER BY p.fechaPagoNoppr DESC
    """)
    List<NoPagoPrestamo> findPagosCuota(
            @Param("idCuota") Long idCuota,
            @Param("idSicom") Integer idSicom);

    @Query("""
        SELECT COALESCE(SUM(p.valorPagoNoppr),0)
        FROM NoPagoPrestamo p
        WHERE p.idNodpr = :idCuota
        AND p.id.idSicom = :idSicom
        AND p.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)
    """)
    java.math.BigDecimal totalPagado(
            @Param("idCuota") Long idCuota,
            @Param("idSicom") Integer idSicom);
}
