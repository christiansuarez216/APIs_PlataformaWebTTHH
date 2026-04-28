package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import lombok.*;

/**
 * Entidad SiCampo.
 * Representa los campos dinámicos configurables del sistema.
 * Optimizada para Spring Data JPA y Arquitectura Multi-tenant.
 */
@Entity
@Table(name="si_campo")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class SiCampo implements Serializable, Versionable<SiCampoPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private SiCampoPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    @Column(name="id_sidop")
    private Integer idSidop;

    @Column(name="nombre_sicam", nullable = false, length = 100)
    private String nombreSicam; // Ej: 'txtSueldo'

    @Column(name="descripcion_sicam", length = 150)
    private String descripcionSicam; // Ej: 'Campo Sueldo Mensual'

    // --- PROPIEDADES DE SEGURIDAD UI ---
    @Column(name="visible_sicam")
    private Boolean visibleSicam;

    @Column(name="lectura_solo_sicam")
    private Boolean lecturaSoloSicam;

    @Column(name="obligatorio_sicam")
    private Boolean obligatorioSicam;

    // --- AUDITORÍA Y CONTROL DE VERSIONES ---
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

    // Relación con la Compañía (Eje de la multi-tenencia)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiCompania siCompania;

    // Relación con el detalle de la opción de menú
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sidop", referencedColumnName="id_sidop", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiDetallOpcion siDetallOpcion;

    // Relación con la sucursal específica
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiSucursal siSucursal;

    @Override
    public void setFechaHasta(Timestamp fecha) {
        if (this.id != null) this.id.setFechaHasta(fecha);
    }
    
    @PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (this.fechaCreacion == null) this.fechaCreacion = ahora;
        if (this.fechaDesde == null) this.fechaDesde = ahora;
        
        // Defaults de UI
        if (this.visibleSicam == null) this.visibleSicam = true;
        if (this.lecturaSoloSicam == null) this.lecturaSoloSicam = false;
        if (this.obligatorioSicam == null) this.obligatorioSicam = false;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}