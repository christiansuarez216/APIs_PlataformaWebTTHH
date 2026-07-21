package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.plataformawebtthh.common.dto.BaseCatalogoAuditoria;
import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.utils.CoreUtils;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad AsCabPerfHora.
 * Define la cabecera de los perfiles de horarios.
 * Orquesta la relación entre días, tipos de horas y asistencia procesada.
 */
@Entity
@Table(name="as_cab_perf_hora")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class AsCabPerfHora extends BaseCatalogoAuditoria implements Serializable, Versionable<AsCabPerfHoraPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private AsCabPerfHoraPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL PERFIL ---
    @Column(name="nombre_ascph", nullable = false, length = 100)
    private String nombreAscph;

    // --- LÓGICA DE CONTROL (Motor de Cálculos) ---
    @Column(name="genera_horas_extra_ascph")
    private Boolean generaHorasExtraAscph;

    @Column(name="paga_nocturnidad_ascph")
    private Boolean pagaNocturnidadAscph;

    @Column(name="minutos_minimo_extra_ascph")
    private Integer minutosMinimoExtraAscph; // Ej: Solo paga si superan 30 min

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
    // RELACIONES @ManyToOne
    // =========================================================================

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false)
    })
    private SiCompania siCompania;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false)
    })
    private SiSucursal siSucursal;

    // =========================================================================
    // COLECCIONES @OneToMany (Con inicialización segura)
    // =========================================================================

    @OneToMany(mappedBy="asCabPerfHora", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<AsAsistencia> asAsistencias = new ArrayList<>();

    @OneToMany(mappedBy="asCabPerfHora", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<AsDetHoraPerf> asDetHoraPerfs = new ArrayList<>();

    @OneToMany(mappedBy="asCabPerfHora", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<AsDetaDiaPerf> asDetaDiaPerfs = new ArrayList<>();

    // =========================================================================
    // MÉTODOS HELPER (Integridad Bidireccional)
    // =========================================================================

    public void addAsAsistencia(AsAsistencia item) {
        asAsistencias.add(item);
        item.setAsCabPerfHora(this);
    }

    public void addAsDetHoraPerf(AsDetHoraPerf item) {
        asDetHoraPerfs.add(item);
        item.setAsCabPerfHora(this);
    }

    public void addAsDetaDiaPerf(AsDetaDiaPerf item) {
        asDetaDiaPerfs.add(item);
        item.setAsCabPerfHora(this);
    }
    
 // =========================================================================
    // MÉTODOS HELPER (Integridad Bidireccional - Eliminación)
    // =========================================================================

    public void removeAsAsistencia(AsAsistencia item) {
        if (this.asAsistencias != null && item != null) {
            this.asAsistencias.remove(item);
            item.setAsCabPerfHora(null);
        }
    }

    public void removeAsDetHoraPerf(AsDetHoraPerf item) {
        if (this.asDetHoraPerfs != null && item != null) {
            this.asDetHoraPerfs.remove(item);
            item.setAsCabPerfHora(null);
        }
    }

    public void removeAsDetaDiaPerf(AsDetaDiaPerf item) {
        if (this.asDetaDiaPerfs != null && item != null) {
            this.asDetaDiaPerfs.remove(item);
            item.setAsCabPerfHora(null);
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
        
        // Configuración por defecto
        if (this.generaHorasExtraAscph == null) this.generaHorasExtraAscph = true;
        if (this.pagaNocturnidadAscph == null) this.pagaNocturnidadAscph = true;
        if (this.minutosMinimoExtraAscph == null) this.minutosMinimoExtraAscph = 31;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        }
    }
}