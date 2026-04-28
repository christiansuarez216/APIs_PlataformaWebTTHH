package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import lombok.*;

/**
 * Entidad NoDetRubrFijo.
 * Almacena el valor específico de los rubros que no varían mes a mes 
 * para un colaborador determinado.
 */
@Entity
@Table(name="no_det_rubr_fijo")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class NoDetRubrFijo implements Serializable, Versionable<NoDetRubrFijoPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private NoDetRubrFijoPK id;

    @Column(name="id_sisuc") private Integer idSisuc;
    @Column(name="id_nocrf") private Long idNocrf;
    @Column(name="id_norub") private Integer idNorub;
    @Column(name="valor_nodrf", precision = 13, scale = 2, nullable = false)
    private BigDecimal valorNodrf;

    @Column(name="observacion_nodrf", length = 250)
    private String observacionNodrf;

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

    // Cabecera que agrupa los rubros fijos del colaborador
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_nocrf", referencedColumnName="id_nocrf", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private NoCabRubrFijo noCabRubrFijo;

    // El rubro específico al que se le asigna el valor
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
	
	@PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (fechaCreacion == null) fechaCreacion = ahora;
        if (fechaDesde == null) fechaDesde = ahora;
        if (valorNodrf == null) valorNodrf = BigDecimal.ZERO;
        
        if (id != null) {
            if (id.getFechaHasta() == null) {
                id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
            }
        }
    }
}