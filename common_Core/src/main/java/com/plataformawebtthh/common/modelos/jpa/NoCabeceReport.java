package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad NoCabeceReport.
 * Define la estructura maestra de los reportes configurables del sistema.
 * Permite agrupar diversos rubros para extracciones de datos específicas.
 */
@Entity
@Table(name="no_cabece_report")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class NoCabeceReport implements Serializable, Versionable<NoCabeceReportPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private NoCabeceReportPK id;
    
    @Column(name="id_sisuc") private Integer idSisuc;

    @Column(name="nombre_nocre", length = 100, nullable = false)
    private String nombreNocre;

    @Column(name="descripcion_nocre", length = 250)
    private String descripcionNocre;

    @Column(name="tipo_repor_nocre", length = 10)
    private String tipoReporNocre; // PDF, EXCEL, TXT, CSV

    @Column(name="estado_nocre", length = 3)
    private String estadoNocre; // 'ACT' o 'INA'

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
    // RELACIONES @ManyToOne (FetchType.LAZY)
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
    // RELACIONES @OneToMany (Detalles del Reporte)
    // =========================================================================

    @OneToMany(mappedBy="noCabeceReport", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<NoDetallReport> noDetallReports;

    // =========================================================================
    // MÉTODOS HELPER (Sincronización Bidireccional)
    // =========================================================================

    public void addNoDetallReport(NoDetallReport detalle) {
        if (this.noDetallReports == null) {
            this.noDetallReports = new ArrayList<>();
        }
        this.noDetallReports.add(detalle);
        detalle.setNoCabeceReport(this);
    }

    public void removeNoDetallReport(NoDetallReport detalle) {
        if (this.noDetallReports != null) {
            this.noDetallReports.remove(detalle);
            detalle.setNoCabeceReport(null);
        }
    }

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (id != null) id.setFechaHasta(fecha);
	}
	
	@PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (fechaCreacion == null) fechaCreacion = ahora;
        if (fechaDesde == null) fechaDesde = ahora;
        if (estadoNocre == null) estadoNocre = "ACT";
        
        if (id != null) {
            if (id.getFechaHasta() == null) {
                id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
            }
        }
    }
}