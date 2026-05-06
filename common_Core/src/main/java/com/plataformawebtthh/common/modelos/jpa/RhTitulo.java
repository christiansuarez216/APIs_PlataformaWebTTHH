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
 * Entidad RhTitulo.
 * Gestiona los títulos académicos dentro del módulo de Recursos Humanos.
 */
@Entity
@Table(name="rh_titulo")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class RhTitulo extends BaseCatalogoAuditoria implements Serializable, Versionable<RhTituloPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private RhTituloPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL TÍTULO ---
    @Column(name="nombre_rhtit", nullable = false, length = 150)
    private String nombreRhtit;

    @Column(name="abreviatura_rhtit", length = 15)
    private String abreviaturaRhtit;

    @Column(name="nivel_instruccion_rhtit")
    private Integer nivelInstruccionRhtit; // 1: Primaria ... 5: PhD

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
    @OneToMany(mappedBy="rhTitulo", cascade = CascadeType.ALL, orphanRemoval = true)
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
        geContacto.setRhTitulo(this);
    }

    public void removeGeContacto(GeContacto geContacto) {
        if (this.geContactos != null) {
            this.geContactos.remove(geContacto);
            geContacto.setRhTitulo(null);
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
        if (this.nivelInstruccionRhtit == null) this.nivelInstruccionRhtit = 3; // Tercer nivel por defecto

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}