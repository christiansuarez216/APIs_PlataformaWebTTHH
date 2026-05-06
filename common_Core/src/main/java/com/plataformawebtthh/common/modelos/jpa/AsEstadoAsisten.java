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
 * Entidad AsEstadoAsisten.
 * Define los estados posibles para los resúmenes de asistencia.
 * Controla el flujo de aprobación antes del cierre de nómina.
 */
@Entity
@Table(name="as_estado_asisten")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class AsEstadoAsisten extends BaseCatalogoAuditoria implements Serializable, Versionable<AsEstadoAsistenPK> {
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private AsEstadoAsistenPK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL ESTADO ---
    @Column(name="nombre_aseas", nullable = false, length = 100)
    private String nombreAseas;

    // --- LÓGICA DE NEGOCIO ---
    @Column(name="genera_alerta_aseas")
    private Boolean generaAlertaAseas;

    @Column(name="afecta_puntualidad_aseas")
    private Boolean afectaPuntualidadAseas;

    // --- ESTÉTICA UI (BLAZOR) ---
    @Column(name="color_hex_aseas", length = 7)
    private String colorHexAseas;

    @Column(name="icono_aseas", length = 50)
    private String iconoAseas;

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
	// RELACIONES @OneToMany (Resúmenes de Asistencia)
	// =========================================================================

	@OneToMany(mappedBy="asEstadoAsisten", cascade = CascadeType.ALL, orphanRemoval = true)
	private List<AsCabResuAsi> asCabResuAsis = new ArrayList<>();

	// =========================================================================
	// MÉTODOS HELPER (Sincronización Bidireccional)
	// =========================================================================

	public void addAsCabResuAsi(AsCabResuAsi asCabResuAsi) {
		this.asCabResuAsis.add(asCabResuAsi);
		asCabResuAsi.setAsEstadoAsisten(this);
	}

	public void removeAsCabResuAsi(AsCabResuAsi asCabResuAsi) {
		this.asCabResuAsis.remove(asCabResuAsi);
		asCabResuAsi.setAsEstadoAsisten(null);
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
        if (this.generaAlertaAseas == null) this.generaAlertaAseas = false;
        if (this.afectaPuntualidadAseas == null) this.afectaPuntualidadAseas = false;
        if (this.colorHexAseas == null) this.colorHexAseas = "#28a745";

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}