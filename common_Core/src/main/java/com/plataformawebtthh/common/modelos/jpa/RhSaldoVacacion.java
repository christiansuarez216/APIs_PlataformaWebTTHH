package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.utils.CoreUtils;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "rh_saldo_vacacion")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class RhSaldoVacacion
        implements Serializable,
        Versionable<RhSaldoVacacionPK> {

    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private RhSaldoVacacionPK id;

    @Column(name = "id_gecon")
    private Integer idGecon;

    @Column(name = "dias_generados_rhsav")
    private BigDecimal diasGenerados;

    @Column(name = "dias_tomados_rhsav")
    private BigDecimal diasTomados;

    @Column(name = "saldo_dias_rhsav")
    private BigDecimal saldoDias;

    @Column(name = "usu_creacion")
    private String usuCreacion;

    @Column(name = "fecha_creacion")
    private Timestamp fechaCreacion;

    @Column(name = "usu_modificacion")
    private String usuModificacion;

    @Column(name = "fecha_modificacion")
    private Timestamp fechaModificacion;

    @Column(name = "fecha_desde")
    private Timestamp fechaDesde;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(
            name = "id_gecon",
            referencedColumnName = "id_gecon",
            insertable = false,
            updatable = false),
        @JoinColumn(
            name = "id_sicom",
            referencedColumnName = "id_sicom",
            insertable = false,
            updatable = false),
        @JoinColumn(
            name = "fecha_hasta",
            referencedColumnName = "fecha_hasta",
            insertable = false,
            updatable = false)
    })
    private GeContacto geContacto;

    @Override
    public void setFechaHasta(
            Timestamp fecha) {

        if (id != null) {
            id.setFechaHasta(fecha);
        }
    }

    @PrePersist
    protected void onCreate() {

        Timestamp ahora =
                Timestamp.valueOf(
                        LocalDateTime.now());

        if (fechaCreacion == null) {
            fechaCreacion = ahora;
        }

        if (fechaDesde == null) {
            fechaDesde = ahora;
        }

        if (id != null
                && id.getFechaHasta() == null) {

            id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        }

        if (diasGenerados == null) {
            diasGenerados = BigDecimal.ZERO;
        }

        if (diasTomados == null) {
            diasTomados = BigDecimal.ZERO;
        }

        if (saldoDias == null) {
            saldoDias = BigDecimal.ZERO;
        }
    }
}