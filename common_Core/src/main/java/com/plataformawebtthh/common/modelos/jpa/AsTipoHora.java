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
 * Entidad AsTipoHora.
 * Clasifica los tipos de horas para el motor de asistencia.
 * Vincula el tiempo trabajado con los rubros contables de nómina (NoRubro).
 */
@Entity
@Table(name="as_tipo_hora")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class AsTipoHora extends BaseCatalogoAuditoria implements Serializable, Versionable<AsTipoHoraPK> {
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private AsTipoHoraPK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL TIPO DE HORA ---
    @Column(name="nombre_astho", nullable = false, length = 100)
    private String nombreAstho;

    @Column(name="codigo_astho", length = 10)
    private String codigoAstho;

    // --- PARÁMETROS DE CÁLCULO (.NET Core Engine) ---
    @Column(name="recargo_astho", precision = 5, scale = 2)
    private BigDecimal recargoAstho; // Ej: 25.00, 50.00, 100.00

    @Column(name="es_hora_base_astho")
    private Boolean esHoraBaseAstho;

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
		@JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
		@JoinColumn(name="id_norub", referencedColumnName="id_norub", insertable=false, updatable=false),
		@JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false)
	})
	private NoRubro noRubro;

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
	// COLECCIONES @OneToMany (Detalles y Resultados)
	// =========================================================================

	@OneToMany(mappedBy="asTipoHora", cascade = CascadeType.ALL, orphanRemoval = true)
	private List<AsDetHoraPerf> asDetHoraPerfs = new ArrayList<>();

	@OneToMany(mappedBy="asTipoHora", cascade = CascadeType.ALL, orphanRemoval = true)
	private List<AsDetResuAsi> asDetResuAsis = new ArrayList<>();

	// =========================================================================
	// MÉTODOS HELPER (Sincronización Bidireccional)
	// =========================================================================

	public void addAsDetHoraPerf(AsDetHoraPerf item) {
		this.asDetHoraPerfs.add(item);
		item.setAsTipoHora(this);
	}

	public void removeAsDetHoraPerf(AsDetHoraPerf item) {
		this.asDetHoraPerfs.remove(item);
		item.setAsTipoHora(null);
	}

	public void addAsDetResuAsi(AsDetResuAsi item) {
		this.asDetResuAsis.add(item);
		item.setAsTipoHora(this);
	}

	public void removeAsDetResuAsi(AsDetResuAsi item) {
		this.asDetResuAsis.remove(item);
		item.setAsTipoHora(null);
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
        
        if (this.recargoAstho == null) this.recargoAstho = BigDecimal.ZERO;
        if (this.esHoraBaseAstho == null) this.esHoraBaseAstho = false;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}