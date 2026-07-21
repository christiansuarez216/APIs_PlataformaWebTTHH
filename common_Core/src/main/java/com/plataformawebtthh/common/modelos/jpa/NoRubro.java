package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.math.BigDecimal;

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
 * Entidad NoRubro. Define los conceptos económicos de nómina, sus fórmulas de
 * cálculo y sus múltiples asociaciones con asistencia, contratos y reportes.
 */
@Entity
@Table(name = "no_rubro")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class NoRubro extends BaseCatalogoAuditoria implements Serializable, Versionable<NoRubroPK> {

	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private NoRubroPK id;

	@Column(name = "id_sisuc")
	private Integer idSisuc;

	// --- DATOS DEL CONCEPTO ---
	@Column(name = "nombre_norub", nullable = false, length = 100)
	private String nombreNorub;

	@Column(name = "codigo_norub", nullable = false, length = 10)
	private String codigoNorub; // Código contable o interno

	// --- LÓGICA DE CÁLCULO ---
	@Column(name = "valor_norub", precision = 14, scale = 4)
	private BigDecimal valorNorub;

	@Column(name = "formula_norub", columnDefinition = "TEXT")
	private String formulaNorub;

	// --- CONFIGURACIÓN LEGAL (VITAL TFM) ---
	@Column(name = "aplica_iess_norub")
	private Boolean aplicaIessNorub; // ¿Aporta al seguro social?

	@Column(name = "aplica_renta_norub")
	private Boolean aplicaRentaNorub; // ¿Base para Impuesto a la Renta?

	@Column(name = "es_provision_norub")
	private Boolean esProvisionNorub; // ¿Es gasto patronal (Fondo Reserva)?

	// --- AUDITORÍA Y VERSIONES ---
	@Column(name = "usu_creacion", nullable = false, updatable = false)
	private String usuCreacion;

	@Column(name = "fecha_creacion", nullable = false, updatable = false)
	private Timestamp fechaCreacion;

	@Column(name = "usu_modificacion")
	private String usuModificacion;

	@Column(name = "fecha_modificacion")
	private Timestamp fechaModificacion;

	@Column(name = "fecha_desde", nullable = false)
	private Timestamp fechaDesde;
	
	@Column(name = "es_acumulador_norub")
	private Boolean esAcumuladorNorub;
	
	@Column(name = "mostrar_rol")
	private Boolean mostrarRol;

	// =========================================================================
	// MOTOR DE NÓMINA PARAMETRIZABLE
	// =========================================================================

	@Column(name = "orden_calculo_norub")
	private Integer ordenCalculoNorub;

	/**
	 * Nombre de la variable que el motor almacenará después de calcular este rubro.
	 *
	 * Ejemplo: SUELDO HE_50 BASE_IESS APORTE_IESS
	 */
	@Column(name = "variable_resultado_norub", length = 50)
	private String variableResultadoNorub;

	/**
	 * Determina si afecta al neto a pagar.
	 *
	 * false: BASE_IESS BASE_RENTA DECIMO_TERCERO (provisión)
	 *
	 * true: SUELDO IESS SEG_MED DESC_ATR
	 */
	@Column(name = "afecta_neto_norub")
	private Boolean afectaNetoNorub;

	// =========================================================================
	// RELACIONES @ManyToOne (FetchType.LAZY)
	// =========================================================================

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
			@JoinColumn(name = "id_noeru", referencedColumnName = "id_noeru", insertable = false, updatable = false),
			@JoinColumn(name = "id_sicom", referencedColumnName = "id_sicom", insertable = false, updatable = false),
			@JoinColumn(name = "fecha_hasta", referencedColumnName = "fecha_hasta", insertable = false, updatable = false) })
	private NoEstadoRubro noEstadoRubro;

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
			@JoinColumn(name = "id_nofca", referencedColumnName = "id_nofca", insertable = false, updatable = false),
			@JoinColumn(name = "id_sicom", referencedColumnName = "id_sicom", insertable = false, updatable = false),
			@JoinColumn(name = "fecha_hasta", referencedColumnName = "fecha_hasta", insertable = false, updatable = false) })
	private NoFormaCalculo noFormaCalculo;

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
			@JoinColumn(name = "id_notru", referencedColumnName = "id_notru", insertable = false, updatable = false),
			@JoinColumn(name = "id_sicom", referencedColumnName = "id_sicom", insertable = false, updatable = false),
			@JoinColumn(name = "fecha_hasta", referencedColumnName = "fecha_hasta", insertable = false, updatable = false) })
	private NoTipoRubro noTipoRubro;

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
			@JoinColumn(name = "id_sicom", referencedColumnName = "id_sicom", insertable = false, updatable = false),
			@JoinColumn(name = "fecha_hasta", referencedColumnName = "fecha_hasta", insertable = false, updatable = false) })
	private SiCompania siCompania;

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
			@JoinColumn(name = "id_sisuc", referencedColumnName = "id_sisuc", insertable = false, updatable = false),
			@JoinColumn(name = "id_sicom", referencedColumnName = "id_sicom", insertable = false, updatable = false),
			@JoinColumn(name = "fecha_hasta", referencedColumnName = "fecha_hasta", insertable = false, updatable = false) })
	private SiSucursal siSucursal;

	// =========================================================================
	// RELACIONES @OneToMany (Colecciones con Helpers)
	// =========================================================================

	@OneToMany(mappedBy = "noRubro", cascade = CascadeType.ALL)
	private List<AsTipoHora> asTipoHoras;

	@OneToMany(mappedBy = "noRubro", cascade = CascadeType.ALL)
	private List<NoDetRubrFijo> noDetRubrFijos;

	@OneToMany(mappedBy = "noRubro", cascade = CascadeType.ALL)
	private List<NoDetaRolRubr> noDetaRolRubrs;

	@OneToMany(mappedBy = "noRubro", cascade = CascadeType.ALL)
	private List<NoDetallReport> noDetallReports;

	@OneToMany(mappedBy = "noRubro", cascade = CascadeType.ALL)
	private List<NoRubroContrat> noRubroContrats;

	@OneToMany(mappedBy = "noRubro", cascade = CascadeType.ALL)
	private List<RhDetallAusent> rhDetallAusents;

	@OneToMany(mappedBy = "noRubro", cascade = CascadeType.ALL)
	private List<RhMotivoAusent> rhMotivoAusents;

	// =========================================================================
	// MÉTODOS HELPER (Sincronización Bidireccional Completa)
	// =========================================================================

	public void addAsTipoHora(AsTipoHora asTipoHora) {
		if (asTipoHoras == null)
			asTipoHoras = new ArrayList<>();
		asTipoHoras.add(asTipoHora);
		asTipoHora.setNoRubro(this);
	}

	public void removeAsTipoHora(AsTipoHora asTipoHora) {
		if (asTipoHoras != null) {
			asTipoHoras.remove(asTipoHora);
			asTipoHora.setNoRubro(null);
		}
	}

	public void addNoDetRubrFijo(NoDetRubrFijo item) {
		if (noDetRubrFijos == null)
			noDetRubrFijos = new ArrayList<>();
		noDetRubrFijos.add(item);
		item.setNoRubro(this);
	}

	public void removeNoDetRubrFijo(NoDetRubrFijo item) {
		if (noDetRubrFijos != null) {
			noDetRubrFijos.remove(item);
			item.setNoRubro(null);
		}
	}

	public void addNoDetaRolRubr(NoDetaRolRubr item) {
		if (noDetaRolRubrs == null)
			noDetaRolRubrs = new ArrayList<>();
		noDetaRolRubrs.add(item);
		item.setNoRubro(this);
	}

	public void removeNoDetaRolRubr(NoDetaRolRubr item) {
		if (noDetaRolRubrs != null) {
			noDetaRolRubrs.remove(item);
			item.setNoRubro(null);
		}
	}

	public void addNoDetallReport(NoDetallReport item) {
		if (noDetallReports == null)
			noDetallReports = new ArrayList<>();
		noDetallReports.add(item);
		item.setNoRubro(this);
	}

	public void removeNoDetallReport(NoDetallReport item) {
		if (noDetallReports != null) {
			noDetallReports.remove(item);
			item.setNoRubro(null);
		}
	}

	public void addNoRubroContrat(NoRubroContrat item) {
		if (noRubroContrats == null)
			noRubroContrats = new ArrayList<>();
		noRubroContrats.add(item);
		item.setNoRubro(this);
	}

	public void removeNoRubroContrat(NoRubroContrat item) {
		if (noRubroContrats != null) {
			noRubroContrats.remove(item);
			item.setNoRubro(null);
		}
	}

	public void addRhDetallAusent(RhDetallAusent item) {
		if (rhDetallAusents == null)
			rhDetallAusents = new ArrayList<>();
		rhDetallAusents.add(item);
		item.setNoRubro(this);
	}

	public void removeRhDetallAusent(RhDetallAusent item) {
		if (rhDetallAusents != null) {
			rhDetallAusents.remove(item);
			item.setNoRubro(null);
		}
	}

	public void addRhMotivoAusent(RhMotivoAusent item) {
		if (rhMotivoAusents == null)
			rhMotivoAusents = new ArrayList<>();
		rhMotivoAusents.add(item);
		item.setNoRubro(this);
	}

	public void removeRhMotivoAusent(RhMotivoAusent item) {
		if (rhMotivoAusents != null) {
			rhMotivoAusents.remove(item);
			item.setNoRubro(null);
		}
	}

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (this.id != null)
			this.id.setFechaHasta(fecha);
	}

	@PrePersist
	protected void onCreate() {
		Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
		if (this.fechaCreacion == null)
			this.fechaCreacion = ahora;
		if (this.fechaDesde == null)
			this.fechaDesde = ahora;

		// Defaults Legales
		if (this.aplicaIessNorub == null)
			this.aplicaIessNorub = true;
		if (this.aplicaRentaNorub == null)
			this.aplicaRentaNorub = true;
		if (this.esProvisionNorub == null)
			this.esProvisionNorub = false;
		if (this.afectaNetoNorub == null)
		    this.afectaNetoNorub = true;
		if (this.ordenCalculoNorub == null)
		    this.ordenCalculoNorub = 9999;
		if (this.valorNorub == null)
			this.valorNorub = BigDecimal.ZERO;
		if (this.esAcumuladorNorub == null)
		    this.esAcumuladorNorub = false;

		if (this.id != null && this.id.getFechaHasta() == null) {
			this.id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
		}
	}
	
	public boolean tieneFormula() {

	    return formulaNorub != null
	            && !formulaNorub.isBlank();
	}
	
	public boolean generaVariable() {

	    return variableResultadoNorub != null
	            && !variableResultadoNorub.isBlank();
	}
}