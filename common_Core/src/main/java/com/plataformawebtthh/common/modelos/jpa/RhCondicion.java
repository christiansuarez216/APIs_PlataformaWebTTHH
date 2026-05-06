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
 * Entidad RhCondicion.
 * Define las condiciones laborales específicas aplicables a los empleados.
 */
@Entity
@Table(name="rh_condicion")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class RhCondicion extends BaseCatalogoAuditoria implements Serializable, Versionable<RhCondicionPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private RhCondicionPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DE LA CONDICIÓN ---
    @Column(name="nombre_rhcon", nullable = false, length = 100)
    private String nombreRhcon;

    @Column(name="codigo_rhcon", length = 10)
    private String codigoRhcon;

    // --- LÓGICA DE BENEFICIO ---
    @Column(name="aplica_exoneracion_rhcon")
    private Boolean aplicaExoneracionRhcon;

    @Column(name="porcentaje_bono_rhcon", precision = 5, scale = 2)
    private BigDecimal porcentajeBonoRhcon;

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

    // Relación bi-direccional con contactos asignados a esta condición
    @OneToMany(mappedBy="rhCondicion", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<GeContacto> geContactos;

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

    // =========================================================================
    // MÉTODOS HELPER (Sincronización Bidireccional)
    // =========================================================================

    public void addGeContacto(GeContacto geContacto) {
        if (this.geContactos == null) {
            this.geContactos = new ArrayList<>();
        }
        this.geContactos.add(geContacto);
        geContacto.setRhCondicion(this);
    }

    public void removeGeContacto(GeContacto geContacto) {
        if (this.geContactos != null) {
            this.geContactos.remove(geContacto);
            geContacto.setRhCondicion(null);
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
        if (this.aplicaExoneracionRhcon == null) this.aplicaExoneracionRhcon = false;
        if (this.porcentajeBonoRhcon == null) this.porcentajeBonoRhcon = BigDecimal.ZERO;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}