package com.plataformawebtthh.repositorios;

import java.sql.Timestamp;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.plataformawebtthh.common.modelos.jpa.RhSaldoVacacion;
import com.plataformawebtthh.common.modelos.jpa.RhSaldoVacacionPK;

public interface RhSaldoVacacionRepository
        extends JpaRepository<
                RhSaldoVacacion,
                RhSaldoVacacionPK> {

    @Query("""
        SELECT v
        FROM RhSaldoVacacion v
        WHERE v.idGecon = :idGecon
        AND v.id.idSicom = :idSicom
        AND v.id.fechaHasta = :fechaHasta
    """)
    Optional<RhSaldoVacacion> obtenerVigente(
            @Param("idGecon") Integer idGecon,
            @Param("idSicom") Integer idSicom,
            @Param("fechaHasta") Timestamp fechaHasta);
    
    @Query(
            value =
            "SELECT nextval('seq_rh_saldo_vacacion')",
            nativeQuery = true)
    Long obtenerSiguienteId();
    
}