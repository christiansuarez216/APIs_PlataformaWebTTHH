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
 * Entidad SiPerfil optimizada.
 * Representa los roles del sistema y sus relaciones con usuarios y permisos.
 */
@Entity
@Table(name="si_perfil")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class SiPerfil implements Serializable, Versionable<SiPerfilPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private SiPerfilPK id;
    
    @Column(name="id_sisuc")
    private Integer idSisuc;

    @Column(name="nombre_siper", nullable = false, length = 50)
    private String nombreSiper;

    @Column(name="descripcion_siper", length = 255)
    private String descripcionSiper;

    @Column(name="es_admin_siper")
    private Boolean esAdminSiper;

    @Column(name="activo_siper")
    private Boolean activoSiper;

    // --- AUDITORÍA TÉCNICA ---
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

    // --- RELACIONES MANY-TO-ONE (Configuración de Tenant) ---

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

    // --- RELACIONES ONE-TO-MANY ---

    @OneToMany(mappedBy="siPerfil", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<SiDetallOpcion> siDetallOpcions;

    @OneToMany(mappedBy="siPerfil")
    private List<SiPerfilProce> siPerfilProces;

    @OneToMany(mappedBy="siPerfil")
    private List<SiUsuario> siUsuarios;

    // --- MÉTODOS HELPER (Sincronización Bidireccional) ---

    // Gestión de Detalles de Opción (Permisos)
    public void addSiDetallOpcion(SiDetallOpcion detalle) {
        if (this.siDetallOpcions == null) this.siDetallOpcions = new ArrayList<>();
        this.siDetallOpcions.add(detalle);
        detalle.setSiPerfil(this);
    }

    public void removeSiDetallOpcion(SiDetallOpcion detalle) {
        if (this.siDetallOpcions != null) {
            this.siDetallOpcions.remove(detalle);
            detalle.setSiPerfil(null);
        }
    }

    // Gestión de Perfiles de Proceso
    public void addSiPerfilProce(SiPerfilProce proceso) {
        if (this.siPerfilProces == null) this.siPerfilProces = new ArrayList<>();
        this.siPerfilProces.add(proceso);
        proceso.setSiPerfil(this);
    }

    public void removeSiPerfilProce(SiPerfilProce proceso) {
        if (this.siPerfilProces != null) {
            this.siPerfilProces.remove(proceso);
            proceso.setSiPerfil(null);
        }
    }

    // Gestión de Usuarios
    public void addSiUsuario(SiUsuario usuario) {
        if (this.siUsuarios == null) this.siUsuarios = new ArrayList<>();
        this.siUsuarios.add(usuario);
        usuario.setSiPerfil(this);
    }

    public void removeSiUsuario(SiUsuario usuario) {
        if (this.siUsuarios != null) {
            this.siUsuarios.remove(usuario);
            usuario.setSiPerfil(null);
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
        if (this.esAdminSiper == null) this.esAdminSiper = false;
        if (this.activoSiper == null) this.activoSiper = true;
        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}