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
 * Entidad SiOpcion.
 * Define las opciones de menú y ventanas disponibles en el sistema.
 */
@Entity
@Table(name="si_opcion")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class SiOpcion implements Serializable, Versionable<SiOpcionPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private SiOpcionPK id;
    
    @Column(name="id_sisuc")
    private Integer idSisuc;

    @Column(name="id_padre_siopc")
    private Integer idPadreSiopc;

    @Column(name="nombre_siopc", nullable = false, length = 100)
    private String nombreSiopc;

    @Column(name="url_siopc", length = 150)
    private String urlSiopc;

    @Column(name="icono_siopc", length = 50)
    private String iconoSiopc;

    @Column(name="orden_siopc")
    private Integer ordenSiopc;

    @Column(name="ventana_siopc", length = 100)
    private String ventanaSiopc;

    @Column(name="estado_siopc")
    private Boolean estadoSiopc;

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

    // --- RELACIONES MANY-TO-ONE (Control de Tenant y Sucursal) ---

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
        @JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false)
    })
    private SiSucursal siSucursal;

    // --- RELACIONES ONE-TO-MANY (Detalles de la Opción) ---

    @OneToMany(mappedBy="siOpcion", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<SiDetallOpcion> siDetallOpcions;

    // --- MÉTODOS HELPER PARA SINCRONIZACIÓN BIDIRECCIONAL ---

    public void addSiDetallOpcion(SiDetallOpcion detalle) {
        if (this.siDetallOpcions == null) {
            this.siDetallOpcions = new ArrayList<>();
        }
        this.siDetallOpcions.add(detalle);
        detalle.setSiOpcion(this);
    }

    public void removeSiDetallOpcion(SiDetallOpcion detalle) {
        if (this.siDetallOpcions != null) {
            this.siDetallOpcions.remove(detalle);
            detalle.setSiOpcion(null);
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
        if (this.estadoSiopc == null) this.estadoSiopc = true;
        if (this.ordenSiopc == null) this.ordenSiopc = 1;
        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}