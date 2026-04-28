package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import lombok.*;

/**
 * Entidad NoDetallReport.
 * Vincula los rubros de nómina con sus respectivas cabeceras de reporte,
 * permitiendo una extracción de datos dinámica y multitenant.
 */
@Entity
@Table(name="no_detall_report")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class NoDetallReport implements Serializable, Versionable<NoDetallReportPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private NoDetallReportPK id;
    
    @Column(name="id_sisuc") private Integer idSisuc;
    @Column(name="id_nocre", insertable=false, updatable=false) private Long idNocre;
    @Column(name="id_norub") private Integer idNorub;

    @Column(name="orden_nodre")
    private Integer ordenNodre;

    @Column(name="etiqueta_nodre", length = 50)
    private String etiquetaNodre;

    @Column(name="mostrar_total_nodre")
    private Boolean mostrarTotalNodre;

    // =========================================================================
    // AUDITORÍA SCD TIPO 2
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

    // Cabecera del reporte (ej: "Reporte de Utilidades")
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_nocre", referencedColumnName="id_nocre", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private NoCabeceReport noCabeceReport;

    // Rubro específico a reportar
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
        if (mostrarTotalNodre == null) mostrarTotalNodre = true;
        
        if (id != null) {
            if (id.getFechaHasta() == null) {
                id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
            }
        }
    }
}