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
 * Entidad RhCargo.
 * Define los puestos de trabajo disponibles en la organización.
 */
@Entity
@Table(name="rh_cargo")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class RhCargo extends BaseCatalogoAuditoria implements Serializable, Versionable<RhCargoPK> {
	
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private RhCargoPK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL PUESTO ---
    @Column(name="nombre_rhcar", nullable = false, length = 100)
    private String nombreRhcar;

    @Column(name="descripcion_rhcar", columnDefinition = "TEXT")
    private String descripcionRhcar;

    // --- CONTROL SALARIAL ---
    @Column(name="sueldo_min_rhcar", precision = 12, scale = 2)
    private BigDecimal sueldoMinRhcar;

    @Column(name="sueldo_max_rhcar", precision = 12, scale = 2)
    private BigDecimal sueldoMaxRhcar;

    // --- JERARQUÍA Y ESTADO ---
    @Column(name="nivel_rhcar")
    private Integer nivelRhcar;

    @Column(name="activo_rhcar")
    private Boolean activoRhcar;

    // --- AUDITORÍA Y CONTROL DE VERSIONES ---
    /*@Column(name="usu_creacion", nullable = false, updatable = false)
    private String usuCreacion;

    @Column(name="fecha_creacion", nullable = false, updatable = false)
    private Timestamp fechaCreacion;

    @Column(name="usu_modificacion")
    private String usuModificacion;

    @Column(name="fecha_modificacion")
    private Timestamp fechaModificacion;

    @Column(name="fecha_desde", nullable = false)
    private Timestamp fechaDesde;*/

	// =========================================================================
	// RELACIONES (MAPEADAS CON LAZY LOADING)
	// =========================================================================

	// Relación bi-direccional con empleados (contactos) que ocupan este cargo
	@OneToMany(mappedBy="rhCargo", cascade = CascadeType.ALL, orphanRemoval = true)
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
		geContacto.setRhCargo(this);
	}

	public void removeGeContacto(GeContacto geContacto) {
		if (this.geContactos != null) {
			this.geContactos.remove(geContacto);
			geContacto.setRhCargo(null);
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
        
        // Inicialización de valores por defecto
        if (this.sueldoMinRhcar == null) this.sueldoMinRhcar = BigDecimal.ZERO;
        if (this.sueldoMaxRhcar == null) this.sueldoMaxRhcar = BigDecimal.ZERO;
        if (this.nivelRhcar == null) this.nivelRhcar = 1;
        if (this.activoRhcar == null) this.activoRhcar = true;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}