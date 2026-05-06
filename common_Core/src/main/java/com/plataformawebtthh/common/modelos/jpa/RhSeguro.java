package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.math.BigDecimal;

import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.plataformawebtthh.common.dto.BaseCatalogoAuditoria;
import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad RhSeguro.
 * Gestiona los distintos tipos de seguros (públicos/privados) asociados a los empleados.
 */
@Entity
@Table(name="rh_seguro")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class RhSeguro extends BaseCatalogoAuditoria implements Serializable, Versionable<RhSeguroPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private RhSeguroPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL SEGURO ---
    @Column(name="nombre_rhseg", nullable = false, length = 100)
    private String nombreRhseg;

    @Column(name="codigo_rhseg", length = 10)
    private String codigoRhseg;

    // --- PARÁMETROS DE CÁLCULO ---
    @Column(name="porcentaje_empleado_rhseg", precision = 5, scale = 2)
    private BigDecimal porcentajeEmpleadoRhseg;

    @Column(name="porcentaje_patronal_rhseg", precision = 5, scale = 2)
    private BigDecimal porcentajePatronalRhseg;

    // --- LÓGICA DE APLICACIÓN ---
    @Column(name="es_seguro_publico_rhseg")
    private Boolean esSeguroPublicoRhseg;

    @Column(name="activo_rhseg")
    private Boolean activoRhseg;

    // --- AUDITORÍA Y VERSIONES ---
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

    // Asociación bi-direccional a GeContacto
    @OneToMany(mappedBy="rhSeguro", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<GeContacto> geContactos;

    // Asociación bi-direccional a SiCompania (Multi-tenant)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiCompania siCompania;

    // Asociación bi-direccional a SiSucursal
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiSucursal siSucursal;

    // =========================================================================
    // MÉTODOS HELPER (Sincronización Bidireccional)
    // =========================================================================

    public void addGeContacto(GeContacto geContacto) {
        if (this.geContactos == null) {
            this.geContactos = new ArrayList<>();
        }
        this.geContactos.add(geContacto);
        geContacto.setRhSeguro(this);
    }

    public void removeGeContacto(GeContacto geContacto) {
        if (this.geContactos != null) {
            this.geContactos.remove(geContacto);
            geContacto.setRhSeguro(null);
        }
    }

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (this.id != null) this.id.setFechaHasta(fecha);
	}
	
	@PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (this.fechaCreacion == null) this.fechaCreacion = ahora;
        if (this.fechaDesde == null) this.fechaDesde = ahora;
        
        // Defaults
        if (this.porcentajeEmpleadoRhseg == null) this.porcentajeEmpleadoRhseg = BigDecimal.ZERO;
        if (this.porcentajePatronalRhseg == null) this.porcentajePatronalRhseg = BigDecimal.ZERO;
        if (this.esSeguroPublicoRhseg == null) this.esSeguroPublicoRhseg = true;
        if (this.activoRhseg == null) this.activoRhseg = true;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}