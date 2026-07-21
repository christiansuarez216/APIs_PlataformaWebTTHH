/**
 * 
 */
package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Timestamp;

import com.plataformawebtthh.common.interfaces.Versionable;

import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "rh_renta_acumulada")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class RhRentaAcumulada
        implements Serializable,
        Versionable<RhRentaAcumuladaPK> {

    @EmbeddedId
    private RhRentaAcumuladaPK id;

    @Column(name = "id_gecon")
    private Integer idGecon;

    @Column(name = "anio_rhrac")
    private Integer anioRhrac;

    @Column(name = "ingreso_gravado_rhrac")
    private BigDecimal ingresoGravadoRhrac;

    @Column(name = "aporte_iess_rhrac")
    private BigDecimal aporteIessRhrac;

    @Column(name = "base_renta_rhrac")
    private BigDecimal baseRentaRhrac;

    @Column(name = "impuesto_retenido_rhrac")
    private BigDecimal impuestoRetenidoRhrac;

    @Column(name = "fecha_desde")
    private Timestamp fechaDesde;

    @Column(name = "usu_creacion")
    private String usuCreacion;

    @Column(name = "fecha_creacion")
    private Timestamp fechaCreacion;

    @Column(name = "usu_modificacion")
    private String usuModificacion;

    @Column(name = "fecha_modificacion")
    private Timestamp fechaModificacion;

    @Override
    public void setFechaHasta(Timestamp fecha) {

        if (id != null) {
            id.setFechaHasta(fecha);
        }
    }
}