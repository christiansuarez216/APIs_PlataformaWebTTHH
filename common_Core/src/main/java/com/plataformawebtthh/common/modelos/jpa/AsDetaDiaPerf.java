package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.utils.CoreUtils;

import lombok.*;

/**
 * Entidad AsDetaDiaPerf.
 * Define la configuración específica de un perfil de asistencia para cada día de la semana.
 * Es el puente entre el calendario (GeDiaSemana) y las reglas de horas (AsCabPerfHora).
 */
@Entity
@Table(name="as_deta_dia_perf")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class AsDetaDiaPerf implements Serializable, Versionable<AsDetaDiaPerfPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private AsDetaDiaPerfPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;
    
    @Column(name = "id_ascph", nullable = false)
    private Integer idAscph;
    
    @Column(name = "id_gedse", nullable = false)
    private Integer idGedse;

    // --- LÓGICA DE NEGOCIO ---
    @Column(name="es_dia_laboral_asddp")
    private Boolean esDiaLaboralAsddp;

    @Column(name="aplica_recargo_noct_asddp")
    private Boolean aplicaRecargoNoctAsddp;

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
    // RELACIONES @ManyToOne (Configuradas para optimización LAZY)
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
        @JoinColumn(name="id_gedse", referencedColumnName="id_gedse", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private GeDiaSemana geDiaSemana;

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
        
        // Defaults
        if (this.esDiaLaboralAsddp == null) this.esDiaLaboralAsddp = true;
        if (this.aplicaRecargoNoctAsddp == null) this.aplicaRecargoNoctAsddp = true;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        }
    }
}