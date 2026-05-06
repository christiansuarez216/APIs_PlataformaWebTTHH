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
 * Entidad GeDiaSemana.
 * Define los días de la semana para la configuración de jornadas laborales.
 * Conecta con el módulo de Asistencia para la gestión de turnos y horarios.
 */
@Entity
@Table(name="ge_dia_semana")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class GeDiaSemana extends BaseCatalogoAuditoria implements Serializable, Versionable<GeDiaSemanaPK> {
	
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private GeDiaSemanaPK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL DÍA ---
    @Column(name="nombre_gedse", nullable = false, length = 30)
    private String nombreGedse;

    @Column(name="numero_dia_gedse", nullable = false)
    private Integer numeroDiaGedse;

    @Column(name="es_laboral_gedse")
    private Boolean esLaboralGedse;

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
	// RELACIONES @OneToMany (Vínculo con Asistencia)
	// =========================================================================

	@OneToMany(mappedBy="geDiaSemana", fetch = FetchType.LAZY)
	private List<AsDetaDiaPerf> asDetaDiaPerfs;

	// =========================================================================
	// MÉTODOS HELPER (Sincronización Bidireccional)
	// =========================================================================

	public AsDetaDiaPerf addAsDetaDiaPerf(AsDetaDiaPerf asDetaDiaPerf) {
		if (this.asDetaDiaPerfs == null) {
			this.asDetaDiaPerfs = new ArrayList<>();
		}
		this.asDetaDiaPerfs.add(asDetaDiaPerf);
		asDetaDiaPerf.setGeDiaSemana(this);

		return asDetaDiaPerf;
	}

	public AsDetaDiaPerf removeAsDetaDiaPerf(AsDetaDiaPerf asDetaDiaPerf) {
		if (this.asDetaDiaPerfs != null) {
			this.asDetaDiaPerfs.remove(asDetaDiaPerf);
			asDetaDiaPerf.setGeDiaSemana(null);
		}

		return asDetaDiaPerf;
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
        if (this.esLaboralGedse == null) this.esLaboralGedse = true;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}