package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import lombok.*;

/**
 * Entidad RhDetallAusent.
 * Almacena el desglose de los ausentismos y su valorización para la nómina.
 */
@Entity
@Table(name="rh_detall_ausent")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class RhDetallAusent implements Serializable, Versionable<RhDetallAusentPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private RhDetallAusentPK id;
    
    @Column(name="id_sisuc") private Integer idSisuc;
    @Column(name="id_rhaus") private Long idRhaus; // Cabecera del Ausentismo
    @Column(name="id_norub") private Integer idNorub; // Rubro (Faltas, Vacaciones, etc.)
    @Column(name="id_nocrp") private Long idNocrp;   // FK al Rol de Pago (opcional)

    @Column(name="cantidad_rhdau", precision = 13, scale = 2)
    private BigDecimal cantidadRhdau;

    @Column(name="valor_rhdau", precision = 13, scale = 2)
    private BigDecimal valorRhdau;

    @Column(name="es_pagado_rhdau")
    private Boolean esPagadoRhdau;

    // =========================================================================
    // AUDITORÍA (SCD TIPO 2)
    // =========================================================================
    @Column(name="usu_creacion", nullable = false, updatable = false)
    private String usuCreacion;

    @Column(name="fecha_creacion", nullable = false, updatable = false)
    private Timestamp fechaCreacion;

    @Column(name="usu_modificacion")
    private String usuModificacion;

    @Column(name="fecha_modificacion")
    private Timestamp fechaModificacion;

    @Column(name="fecha_desde", nullable = false)
    private Timestamp fechaDesde;

    // =========================================================================
    // RELACIONES (MAPEADAS CON LAZY LOADING)
    // =========================================================================

    // Relación con el rubro de nómina que se verá afectado
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_norub", referencedColumnName="id_norub", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private NoRubro noRubro;

    // Relación con el registro maestro de ausentismo
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_rhaus", referencedColumnName="id_rhaus", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private RhAusentismo rhAusentismo;

    // Relación multi-tenant con la Compañía
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiCompania siCompania;

    // Relación con la Sucursal
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiSucursal siSucursal;

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (id != null) id.setFechaHasta(fecha);
	}
	
	@PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (fechaCreacion == null) fechaCreacion = ahora;
        if (fechaDesde == null) fechaDesde = ahora;
        if (esPagadoRhdau == null) esPagadoRhdau = false;
        
        if (id != null) {
            if (id.getFechaHasta() == null) {
                id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
            }
        }
    }
}