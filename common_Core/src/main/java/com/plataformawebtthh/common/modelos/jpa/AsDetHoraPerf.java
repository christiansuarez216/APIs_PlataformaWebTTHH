package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.LocalTime;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.utils.CoreUtils;

import lombok.*;

/**
 * Entidad AsDetHoraPerf.
 * Define el rango horario (inicio/fin) para un tipo de hora específico
 * dentro de un perfil de asistencia.
 */
@Entity
@Table(name="as_det_hora_perf")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class AsDetHoraPerf implements Serializable, Versionable<AsDetHoraPerfPK> {
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private AsDetHoraPerfPK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;
	
	@Column(name = "id_ascph", nullable = false)
	private Integer idAscph;
	
	@Column(name = "id_astho", nullable = false)
	private Integer idAstho;

    // --- CONFIGURACIÓN DE RANGOS ---
    @Column(name="hora_inicia_asdhp", nullable = false)
    private LocalTime horaIniciaAsdhp;

    @Column(name="hora_final_asdhp", nullable = false)
    private LocalTime horaFinalAsdhp;

    // --- LÓGICA DE NEGOCIO ---
    @Column(name="prioridad_asdhp")
    private Integer prioridadAsdhp;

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
	// RELACIONES @ManyToOne (Configuración)
	// =========================================================================

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
		@JoinColumn(name="id_ascph", referencedColumnName="id_ascph", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
	})
	@JsonIgnore
	private AsCabPerfHora asCabPerfHora;

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
		@JoinColumn(name="id_astho", referencedColumnName="id_astho", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
	})
	private AsTipoHora asTipoHora;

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

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (this.id != null) this.id.setFechaHasta(fecha);
	}
	
	@PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (this.fechaCreacion == null) this.fechaCreacion = ahora;
        if (this.fechaDesde == null) this.fechaDesde = ahora;
        
        if (this.prioridadAsdhp == null) this.prioridadAsdhp = 1;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        }
    }
}