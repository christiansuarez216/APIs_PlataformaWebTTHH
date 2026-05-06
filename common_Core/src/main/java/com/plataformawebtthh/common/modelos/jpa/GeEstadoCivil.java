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
 * Entidad GeEstadoCivil.
 * Define el catálogo maestro de estados civiles del sistema.
 * Esencial para reportes gubernamentales y cálculos de beneficios familiares.
 */
@Entity
@Table(name="ge_estado_civil")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class GeEstadoCivil extends BaseCatalogoAuditoria implements Serializable, Versionable<GeEstadoCivilPK> {
	
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private GeEstadoCivilPK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL CATÁLOGO ---
    @Column(name="nombre_geeci", nullable = false, length = 50)
    private String nombreGeeci;

    @Column(name="codigo_geeci", length = 5)
    private String codigoGeeci;

    @Column(name="activo_geeci")
    private Boolean activoGeeci;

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
	// RELACIONES @OneToMany (Vínculo con Contactos)
	// =========================================================================

	@OneToMany(mappedBy="geEstadoCivil", fetch = FetchType.LAZY)
	private List<GeContacto> geContactos;

	// =========================================================================
	// MÉTODOS HELPER (Sincronización Bidireccional)
	// =========================================================================

	public GeContacto addGeContacto(GeContacto geContacto) {
		if (this.geContactos == null) {
			this.geContactos = new ArrayList<>();
		}
		this.geContactos.add(geContacto);
		geContacto.setGeEstadoCivil(this);

		return geContacto;
	}

	public GeContacto removeGeContacto(GeContacto geContacto) {
		if (this.geContactos != null) {
			this.geContactos.remove(geContacto);
			geContacto.setGeEstadoCivil(null);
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
        if (this.activoGeeci == null) this.activoGeeci = true;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}