package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.math.BigDecimal;

import jakarta.persistence.*;
import java.util.Date;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.modelos.emunerados.EstadoRolEnum;
import com.plataformawebtthh.common.utils.CoreUtils;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad NoCabeceraRol. Orquestador principal de un ciclo de nómina. Define el
 * periodo de cálculo y agrupa los detalles individuales de cada colaborador.
 */
@Entity
@Table(name = "no_cabecera_rol")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class NoCabeceraRol implements Serializable, Versionable<NoCabeceraRolPK> {

	private static final long serialVersionUID = 1L;

	@EmbeddedId
	private NoCabeceraRolPK id;

	@Column(name = "id_sisuc")
	private Integer idSisuc;
	@Column(name = "id_notro")
	private Integer idNotro; // Tipo de Rol (Mensual/Quincenal)
	@Column(name = "id_noest")
	private Integer idNoest; // Estado (Borrador/Cerrado)
	@Column(name = "id_noesr")
	private Integer idNoesr;

	@Column(name = "fecha_inici_nocro", nullable = false)
	private Date fechaIniciNocro;

	@Column(name = "fecha_final_nocro", nullable = false)
	private Date fechaFinalNocro;

	@Column(name = "total_ingresos_nocro", precision = 15, scale = 2)
	private BigDecimal totalIngresosNocro;

	@Column(name = "total_egresos_nocro", precision = 15, scale = 2)
	private BigDecimal totalEgresosNocro;

	@Column(name = "total_neto_nocro", precision = 15, scale = 2)
	private BigDecimal totalNetoNocro;

	@Column(name = "cantidad_empleados_nocro")
	private Integer cantidadEmpleadosNocro;

	@Column(name = "observacion_nocro", length = 250)
	private String observacionNocro;

	// =========================================================================
	// AUDITORÍA SCD TIPO 2
	// =========================================================================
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
	
	@Column(name = "id_cocom")
	private Long idCocom;
	
	@Column(name = "estado_contable_nocro")
	private String estadoContableNocro;

	// =========================================================================
	// RELACIONES @ManyToOne (FetchType.LAZY)
	// =========================================================================

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
			@JoinColumn(name = "id_notro", referencedColumnName = "id_notro", insertable = false, updatable = false),
			@JoinColumn(name = "id_sicom", referencedColumnName = "id_sicom", insertable = false, updatable = false),
			@JoinColumn(name = "fecha_hasta", referencedColumnName = "fecha_hasta", insertable = false, updatable = false) })
	private NoTipoRol noTipoRol;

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
	// RELACIONES @OneToMany (Empleados vinculados al Rol)
	// =========================================================================

	@OneToMany(mappedBy = "noCabeceraRol", cascade = CascadeType.ALL, orphanRemoval = true)
	private List<NoDetaRolEmpl> noDetaRolEmpls;

	@ManyToOne(fetch = FetchType.LAZY)
	@JoinColumns({
			@JoinColumn(name = "id_noesr", referencedColumnName = "id_noesr", insertable = false, updatable = false),
			@JoinColumn(name = "id_sicom", referencedColumnName = "id_sicom", insertable = false, updatable = false),
			@JoinColumn(name = "fecha_hasta", referencedColumnName = "fecha_hasta", insertable = false, updatable = false) })
	private NoEstadoRol noEstadoRol;

	// =========================================================================
	// MÉTODOS HELPER (Sincronización Bidireccional)
	// =========================================================================

	public void addNoDetaRolEmpl(NoDetaRolEmpl detalle) {
		if (this.noDetaRolEmpls == null) {
			this.noDetaRolEmpls = new ArrayList<>();
		}
		this.noDetaRolEmpls.add(detalle);
		detalle.setNoCabeceraRol(this);
	}

	public void removeNoDetaRolEmpl(NoDetaRolEmpl detalle) {
		if (this.noDetaRolEmpls != null) {
			this.noDetaRolEmpls.remove(detalle);
			detalle.setNoCabeceraRol(null);
		}
	}

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (id != null)
			id.setFechaHasta(fecha);
	}
	

	@PrePersist
	protected void onCreate() {
		Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
		if (fechaCreacion == null)
			fechaCreacion = ahora;
		if (fechaDesde == null)
			fechaDesde = ahora;
		if (totalIngresosNocro == null)
			totalIngresosNocro = BigDecimal.ZERO;
		if (totalEgresosNocro == null)
			totalEgresosNocro = BigDecimal.ZERO;
		if (totalNetoNocro == null)
			totalNetoNocro = BigDecimal.ZERO;

		if (id != null) {
			if (id.getFechaHasta() == null) {
				id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
			}
		}
	}
	
	@Transient
	public EstadoRolEnum getEstadoRol() {

	    if (noEstadoRol == null) {
	        return EstadoRolEnum.BORRADOR;
	    }

	    return noEstadoRol.getEstado();
	}
	
	@Transient
	public boolean isContabilizado() {

	    return "C".equalsIgnoreCase(
	            estadoContableNocro);
	}
	
	@Transient
	public String getEstadoContableDescripcion() {

	    if (estadoContableNocro == null) {
	        return "NO CONTABILIZADO";
	    }

	    return switch (estadoContableNocro.toUpperCase()) {

	        case "P" -> "PENDIENTE";

	        case "C" -> "CONTABILIZADO";

	        case "R" -> "REVERSADO";

	        default -> estadoContableNocro;
	    };
	}
}