package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.util.Date;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad AsCabResuAsi.
 * Representa la cabecera del resumen consolidado de asistencia por periodo.
 * Es el nexo final entre el control de tiempos y la generación de la nómina.
 */
@Entity
@Table(name="as_cab_resu_asis")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class AsCabResuAsi implements Serializable, Versionable<AsCabResuAsiPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private AsCabResuAsiPK id;

    @Column(name="id_sisuc") private Integer idSisuc;
    @Column(name="id_notro") private Integer idNotro; // Rol: Mensual, Quincenal
    @Column(name="id_aseas") private Integer idAseas; // Estado: Borrador, Cerrado
    
    @Temporal(TemporalType.DATE)
    @Column(name="fecha_inici_ascra", nullable = false)
    private Date fechaIniciAscra;

    @Temporal(TemporalType.DATE)
    @Column(name="fecha_final_ascra", nullable = false)
    private Date fechaFinalAscra;

    @Column(name="descripcion_ascra", length = 250)
    private String descripcionAscra;

    @Column(name="total_empleados_ascra")
    private Integer totalEmpleadosAscra;

    @Column(name="es_calculo_final_ascra")
    private Boolean esCalculoFinalAscra;

    // =========================================================================
    // AUDITORÍA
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
    // RELACIONES @ManyToOne (Perezosas para optimización)
    // =========================================================================

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
        @JoinColumn(name="id_aseas", referencedColumnName="id_aseas", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false)
    })
    private AsEstadoAsisten asEstadoAsisten;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
        @JoinColumn(name="id_notro", referencedColumnName="id_notro", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false)
    })
    private NoTipoRol noTipoRol;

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
    // COLECCIONES @OneToMany
    // =========================================================================

    @OneToMany(mappedBy="asCabResuAsi", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<AsDetResuAsi> asDetResuAsis = new ArrayList<>();

    // =========================================================================
    // MÉTODOS HELPER (Integridad de la asociación)
    // =========================================================================

    public void addAsDetResuAsi(AsDetResuAsi detalle) {
        if (this.asDetResuAsis == null) this.asDetResuAsis = new ArrayList<>();
        this.asDetResuAsis.add(detalle);
        detalle.setAsCabResuAsi(this);
    }

    public void removeAsDetResuAsi(AsDetResuAsi detalle) {
        if (this.asDetResuAsis != null) {
            this.asDetResuAsis.remove(detalle);
            detalle.setAsCabResuAsi(null);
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
        if (totalEmpleadosAscra == null) totalEmpleadosAscra = 0;
        if (esCalculoFinalAscra == null) esCalculoFinalAscra = false;
        
        if (id != null && id.getFechaHasta() == null) {
            id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}