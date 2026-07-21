package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.utils.CoreUtils;

import lombok.*;

/**
 * Entidad NoDetaRolRubr.
 * Almacena el valor monetario resultante de procesar un rubro 
 * para un colaborador en un periodo de nómina específico.
 */
@Entity
@Table(name="no_deta_rol_rubr")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class NoDetaRolRubr implements Serializable, Versionable<NoDetaRolRubrPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private NoDetaRolRubrPK id;
    
    @Column(name="id_sisuc") private Integer idSisuc;
    @Column(name="id_nodre") private Long idNodre;
    @Column(name="id_norub") private Integer idNorub;

    @Column(name="cantidad_nodrr", precision = 13, scale = 2)
    private BigDecimal cantidadNodrr;

    @Column(name="valor_nodrr", precision = 13, scale = 2, nullable = false)
    private BigDecimal valorNodrr;
    
    @Column(name="observacion_nodrr", length = 1000)
    private String observacionNodrr;
    
    @Column(name="formula_aplicada_nodrr", columnDefinition = "TEXT")
    private String formulaAplicadaNodrr;
    
    @Column(name="variable_resultado_nodrr", length = 50)
    private String variableResultadoNodrr;
    
    @Column(name="valor_unitario_nodrr", precision = 13, scale = 6)
    private BigDecimal valorUnitarioNodrr;

    @Column(name="tipo_mov_nodrr", length = 1)
    private String tipoMovNodrr; // 'I' Ingreso, 'E' Egreso, 'P' Informativo

    @Column(name="orden_nodrr")
    private Integer ordenNodrr;

    // =========================================================================
    // AUDITORÍA Y SCD TIPO 2
    // =========================================================================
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
    // RELACIONES (MAPEADAS CON LAZY LOADING)
    // =========================================================================

    // Vinculación con el detalle del empleado en el rol (su cabecera individual)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_nodre", referencedColumnName="id_nodre", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private NoDetaRolEmpl noDetaRolEmpl;

    // Referencia al rubro original (Sueldo, IESS, etc.)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_norub", referencedColumnName="id_norub", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private NoRubro noRubro;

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

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (id != null) id.setFechaHasta(fecha);
	}
	
	@Transient
	public boolean esIngreso() {

	    return "I".equals(tipoMovNodrr);
	}

	@Transient
	public boolean esEgreso() {

	    return "E".equals(tipoMovNodrr);
	}

	@Transient
	public boolean esInformativo() {

	    return "P".equals(tipoMovNodrr);
	}

	@Transient
	public boolean esProvision() {

	    return "R".equals(tipoMovNodrr);
	}
	
	@Transient
	public BigDecimal obtenerValorUnitarioCalculado() {

	    if (cantidadNodrr == null
	            || cantidadNodrr.compareTo(BigDecimal.ZERO) == 0) {

	        return valorNodrr;
	    }

	    return valorNodrr.divide(
	            cantidadNodrr,
	            6,
	            java.math.RoundingMode.HALF_UP);
	}
	
	@PrePersist
	protected void onCreate() {

	    Timestamp ahora =
	            Timestamp.valueOf(
	                    LocalDateTime.now());

	    if (fechaCreacion == null)
	        fechaCreacion = ahora;

	    if (fechaDesde == null)
	        fechaDesde = ahora;

	    if (cantidadNodrr == null)
	        cantidadNodrr = BigDecimal.ONE;

	    if (valorUnitarioNodrr == null)
	        valorUnitarioNodrr = BigDecimal.ZERO;

	    if (valorNodrr == null)
	        valorNodrr = BigDecimal.ZERO;

	    if (ordenNodrr == null)
	        ordenNodrr = 0;

	    if (tipoMovNodrr == null)
	        tipoMovNodrr = "P";

	    if (id != null
	            && id.getFechaHasta() == null) {

	        id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
	    }
	}
	
	@PreUpdate
	protected void onUpdate() {

	    fechaModificacion =
	            Timestamp.valueOf(
	                    LocalDateTime.now());
	}
}