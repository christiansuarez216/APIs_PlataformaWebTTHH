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
 * Entidad NoTipoRubro.
 * Define la categorización de los conceptos de nómina (Ingresos, Egresos, etc.) 
 * y su comportamiento aritmético en los cálculos.
 */
@Entity
@Table(name="no_tipo_rubro")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class NoTipoRubro extends BaseCatalogoAuditoria implements Serializable, Versionable<NoTipoRubroPK> {
	
	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private NoTipoRubroPK id;

	@Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DE LA NATURALEZA ---
    @Column(name="nombre_notru", nullable = false, length = 100)
    private String nombreNotru;

    @Column(name="signo_notru")
    private Integer signoNotru; // 1: Suma, -1: Resta, 0: Informativo

    // --- ESTÉTICA UI (BLAZOR) ---
    @Column(name="color_ui_notru", length = 7)
    private String colorUiNotru;

    @Column(name="orden_visual_notru")
    private Integer ordenVisualNotru;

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
    
	@Column(name = "codigo_notru")
	private String codigoNotru;
	
	@Column(name = "tipo_movimiento_notru")
	private String tipoMovimientoNotru;


	// =========================================================================
	// RELACIONES (MAPEADAS CON LAZY LOADING)
	// =========================================================================

	// Relación bi-direccional con los rubros específicos de esta categoría
	@OneToMany(mappedBy="noTipoRubro", cascade = CascadeType.ALL, orphanRemoval = true)
	private List<NoRubro> noRubros;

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

	public void addNoRubro(NoRubro noRubro) {
		if (this.noRubros == null) {
			this.noRubros = new ArrayList<>();
		}
		this.noRubros.add(noRubro);
		noRubro.setNoTipoRubro(this);
	}

	public void removeNoRubro(NoRubro noRubro) {
		if (this.noRubros != null) {
			this.noRubros.remove(noRubro);
			noRubro.setNoTipoRubro(null);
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
        
        // Defaults
        if (this.signoNotru == null) this.signoNotru = 1;
        if (this.colorUiNotru == null) this.colorUiNotru = "#000000";
        if (this.ordenVisualNotru == null) this.ordenVisualNotru = 1;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        }
    }
	
	@Transient
	public boolean esIngreso() {

	    return "INGRESO".equals(codigoNotru);
	}

	@Transient
	public boolean esEgreso() {

	    return "EGRESO".equals(codigoNotru);
	}

	@Transient
	public boolean esProvision() {

	    return "PROVISION".equals(codigoNotru);
	}

	@Transient
	public boolean esInformativo() {

	    return "INFORMATIVO".equals(codigoNotru);
	}
}