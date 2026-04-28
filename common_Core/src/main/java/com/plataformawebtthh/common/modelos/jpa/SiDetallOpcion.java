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
 * Entidad SiDetallOpcion.
 * Cruce de información entre Perfiles y Opciones de Menú.
 * Optimizada para el control de acceso en el TFM.
 */
@Entity
@Table(name="si_detall_opcion")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class SiDetallOpcion implements Serializable, Versionable<SiDetallOpcionPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private SiDetallOpcionPK id;
    
    @Column(name="id_sisuc")
    private Integer idSisuc;

    @Column(name="id_siper")
    private Integer idSiper;

    @Column(name="id_siopc")
    private Integer idSiopc;

    @Column(name="puede_leer_sidop")
    private Boolean puedeLeerSidop;

    @Column(name="puede_crear_sidop")
    private Boolean puedeCrearSidop;

    @Column(name="puede_modif_sidop")
    private Boolean puedeModifSidop;

    @Column(name="puede_elimin_sidop")
    private Boolean puedeEliminSidop;

    @Column(name="puede_report_sidop")
    private Boolean puedeReportSidop;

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

    // --- RELACIONES MANY-TO-ONE (Configuración de Tenant y Seguridad) ---

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false)
    })
    private SiCompania siCompania;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_siopc", referencedColumnName="id_siopc", insertable=false, updatable=false)
    })
    private SiOpcion siOpcion;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_siper", referencedColumnName="id_siper", insertable=false, updatable=false)
    })
    private SiPerfil siPerfil;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false)
    })
    private SiSucursal siSucursal;

    // --- RELACIONES ONE-TO-MANY (Campos específicos de la opción) ---

    @OneToMany(mappedBy="siDetallOpcion", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<SiCampo> siCampos;

    // --- MÉTODOS HELPER (Sincronización Bidireccional) ---

    public void addSiCampo(SiCampo campo) {
        if (this.siCampos == null) {
            this.siCampos = new ArrayList<>();
        }
        this.siCampos.add(campo);
        campo.setSiDetallOpcion(this);
    }

    public void removeSiCampo(SiCampo campo) {
        if (this.siCampos != null) {
            this.siCampos.remove(campo);
            campo.setSiDetallOpcion(null);
        }
    }
    
    @Override
    public void setFechaHasta(Timestamp fecha) {
        if (this.id != null) this.id.setFechaHasta(fecha);
    }

    @Override
    public void setFechaDesde(Timestamp fecha) {
        this.fechaDesde = fecha;
    }

    @Override
    public void setFechaModificacion(Timestamp fecha) {
        this.fechaModificacion = fecha;
    }

    @Override
    public void setUsuModificacion(String usuario) {
        this.usuModificacion = usuario;
    }

    @PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (this.fechaCreacion == null) this.fechaCreacion = ahora;
        if (this.fechaDesde == null) this.fechaDesde = ahora;
        
        // Defaults de seguridad
        if (this.puedeLeerSidop == null) this.puedeLeerSidop = true;
        if (this.puedeCrearSidop == null) this.puedeCrearSidop = false;
        if (this.puedeModifSidop == null) this.puedeModifSidop = false;
        if (this.puedeEliminSidop == null) this.puedeEliminSidop = false;
        if (this.puedeReportSidop == null) this.puedeReportSidop = false;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}