package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;

import jakarta.persistence.*;
import lombok.*;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;

@Entity
@Table(name = "no_cab_prestamo")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class NoCabPrestamo implements Serializable, Versionable<NoCabPrestamoPK> {

    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private NoCabPrestamoPK id;

    @Column(name = "id_sisuc")
    private Integer idSisuc;

    @Column(name = "id_gecon")
    private Integer idGecon;

    @Column(name = "id_norub")
    private Integer idNorub;

    @Column(name = "fecha_prestamo_nocpr")
    private LocalDate fechaPrestamoNocpr;

    @Column(name = "valor_prestamo_nocpr")
    private BigDecimal valorPrestamoNocpr;

    @Column(name = "numero_cuotas_nocpr")
    private Integer numeroCuotasNocpr;

    @Column(name = "valor_cuota_nocpr")
    private BigDecimal valorCuotaNocpr;

    @Column(name = "saldo_pendiente_nocpr")
    private BigDecimal saldoPendienteNocpr;

    @Column(name = "observacion_nocpr")
    private String observacionNocpr;

    @Column(name = "estado_nocpr")
    private String estadoNocpr;

    @Column(name="usu_creacion")
    private String usuCreacion;

    @Column(name="fecha_creacion")
    private Timestamp fechaCreacion;

    @Column(name="usu_modificacion")
    private String usuModificacion;

    @Column(name="fecha_modificacion")
    private Timestamp fechaModificacion;

    @Column(name="fecha_desde")
    private Timestamp fechaDesde;
    
    @Column(name = "descontar_en_nomina_nocpr")
    private Boolean descontarEnNominaNocpr;
    
    @Column(name = "estado_aprobacion_nocpr")
    private String estadoAprobacionNocpr;

    @Column(name = "usuario_aprobacion_nocpr")
    private String usuarioAprobacionNocpr;

    @Column(name = "fecha_aprobacion_nocpr")
    private Timestamp fechaAprobacionNocpr;

    @Column(name = "observacion_aprobacion_nocpr")
    private String observacionAprobacionNocpr;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_gecon", referencedColumnName="id_gecon", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private GeContacto geContacto;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_norub", referencedColumnName="id_norub", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private NoRubro noRubro;

    @Override
    public void setFechaHasta(Timestamp fecha) {
        if (id != null) {
            id.setFechaHasta(fecha);
        }
    }

    @PrePersist
    protected void onCreate() {

        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());

        if (fechaCreacion == null)
            fechaCreacion = ahora;

        if (fechaDesde == null)
            fechaDesde = ahora;

        if (id != null && id.getFechaHasta() == null) {
            id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        }
    }
}