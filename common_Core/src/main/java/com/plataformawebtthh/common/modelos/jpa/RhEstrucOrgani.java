package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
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
 * Entidad RhEstrucOrgani.
 * Define los departamentos, áreas o unidades que conforman el organigrama.
 */
@Entity
@Table(name="rh_estruc_organi")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class RhEstrucOrgani extends BaseCatalogoAuditoria implements Serializable, Versionable<RhEstrucOrganiPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private RhEstrucOrganiPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DE LA ESTRUCTURA ---
    @Column(name="nombre_rheor", nullable = false, length = 100)
    private String nombreRheor;

    @Column(name="codigo_rheor", length = 20)
    private String codigoRheor;

    @Column(name="centro_costo_rheor", length = 50)
    private String centroCostoRheor;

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

    // Relación bi-direccional con contactos asignados a esta unidad
    @OneToMany(mappedBy="rhEstrucOrgani", cascade = CascadeType.ALL, orphanRemoval = true)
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
        geContacto.setRhEstrucOrgani(this);
    }

    public void removeGeContacto(GeContacto geContacto) {
        if (this.geContactos != null) {
            this.geContactos.remove(geContacto);
            geContacto.setRhEstrucOrgani(null);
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
        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}