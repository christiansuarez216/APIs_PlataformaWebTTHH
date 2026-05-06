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
 * Entidad GeGenero.
 * Define el catálogo maestro de géneros para la plataforma.
 * Se vincula a GeContacto para la gestión de perfiles de colaboradores.
 */
@Entity
@Table(name="ge_genero")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class GeGenero extends BaseCatalogoAuditoria implements Serializable, Versionable<GeGeneroPK> {
	
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private GeGeneroPK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL CATÁLOGO ---
    @Column(name="nombre_gegen", nullable = false, length = 50)
    private String nombreGegen;

    @Column(name="codigo_gegen", length = 5)
    private String codigoGegen;

    @Column(name="activo_gegen")
    private Boolean activoGegen;

    // --- AUDITORÍA Y CONTROL DE VERSIONES ---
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
	// RELACIONES @ManyToOne (FetchType.LAZY)
	// =========================================================================

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
	})
	private SiCompania siCompania;

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
		@JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
	})
	private SiSucursal siSucursal;

	// =========================================================================
	// RELACIONES @OneToMany (Vínculo con Contactos/Empleados)
	// =========================================================================

	@OneToMany(mappedBy="geGenero", fetch = FetchType.LAZY)
	private List<GeContacto> geContactos;

	// =========================================================================
	// MÉTODOS HELPER (Sincronización Bidireccional)
	// =========================================================================

	public GeContacto addGeContacto(GeContacto geContacto) {
		if (this.geContactos == null) {
			this.geContactos = new ArrayList<>();
		}
		this.geContactos.add(geContacto);
		geContacto.setGeGenero(this);

		return geContacto;
	}

	public GeContacto removeGeContacto(GeContacto geContacto) {
		if (this.geContactos != null) {
			this.geContactos.remove(geContacto);
			geContacto.setGeGenero(null);
		}

		return geContacto;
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
        if (this.activoGegen == null) this.activoGegen = true;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}