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
 * Entidad AsTipoAsistenc.
 * Clasifica los tipos de marcación (Entrada, Salida, Almuerzo, etc.).
 * Es el catálogo maestro para el motor de validación de asistencia.
 */
@Entity
@Table(name="as_tipo_asistenc")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class AsTipoAsistenc extends BaseCatalogoAuditoria implements Serializable, Versionable<AsTipoAsistencPK> {
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private AsTipoAsistencPK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL TIPO ---
    @Column(name="nombre_astas", nullable = false, length = 100)
    private String nombreAstas;

    // --- LÓGICA DE NEGOCIO ---
    @Column(name="sentido_astas")
    private Integer sentidoAstas; // 1: Entrada, -1: Salida, 0: Info

    @Column(name="es_tiempo_alimentacion")
    private Boolean esTiempoAlimentacion;

    @Column(name="exige_ubicacion_astas")
    private Boolean exigeUbicacionAstas;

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
	// RELACIONES @OneToMany (Vínculo con Marcaciones)
	// =========================================================================

	@OneToMany(mappedBy="asTipoAsistenc", cascade = CascadeType.ALL, orphanRemoval = true)
	private List<AsAsistencia> asAsistencias = new ArrayList<>();

	// =========================================================================
	// MÉTODOS HELPER (Sincronización Bidireccional)
	// =========================================================================

	public void addAsAsistencia(AsAsistencia asAsistencia) {
		this.asAsistencias.add(asAsistencia);
		asAsistencia.setAsTipoAsistenc(this);
	}

	public void removeAsAsistencia(AsAsistencia asAsistencia) {
		this.asAsistencias.remove(asAsistencia);
		asAsistencia.setAsTipoAsistenc(null);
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
        if (this.sentidoAstas == null) this.sentidoAstas = 1;
        if (this.esTiempoAlimentacion == null) this.esTiempoAlimentacion = false;
        if (this.exigeUbicacionAstas == null) this.exigeUbicacionAstas = false;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}