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
@Table(name = "no_acumulado_provision")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class NoAcumuladoProvision
        implements Serializable,
        Versionable<NoAcumuladoProvisionPK> {

    @EmbeddedId
    private NoAcumuladoProvisionPK id;

    @Column(name = "id_gecon")
    private Integer idGecon;

    @Column(name = "anio_noacp")
    private Integer anioNoacp;

    @Column(name = "decimo_tercero_noacp")
    private BigDecimal decimoTerceroNoacp;

    @Column(name = "decimo_cuarto_noacp")
    private BigDecimal decimoCuartoNoacp;

    @Column(name = "fondo_reserva_noacp")
    private BigDecimal fondoReservaNoacp;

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

    @Override
    public void setFechaHasta(
            Timestamp fecha) {

        if (id != null) {
            id.setFechaHasta(fecha);
        }
    }
}
