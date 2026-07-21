package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;
import java.util.ArrayList;

import com.plataformawebtthh.common.dto.BaseCatalogoAuditoria;
import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name="ge_lugar_geograf")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class GeLugarGeograf extends BaseCatalogoAuditoria implements Serializable, Versionable<GeLugarGeografPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private GeLugarGeografPK id;

    // Campos Espejo para Inserción
    @Column(name="id_lugar_id_gelge")
    private Integer idLugarIdGelge;

    @Column(name="nombre_gelge", nullable = false, length = 100)
    private String nombreGelge;

    @Column(name="codigo_gelge", length = 20)
    private String codigoGelge;

    @Column(name="nivel_gelge")
    private Integer nivelGelge;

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
    // RELACIONES (SOLO CONSULTA / MAPPED)
    // =========================================================================

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_lugar_id_gelge", referencedColumnName="id_gelge", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private GeLugarGeograf padre;

    @Builder.Default
    @OneToMany(mappedBy="padre", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<GeLugarGeograf> subUbicaciones = new ArrayList<>();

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
    // MÉTODOS HELPER
    // =========================================================================

    public void addSubUbicacion(GeLugarGeograf sub) {
        this.subUbicaciones.add(sub);
        sub.setPadre(this);
        sub.setIdLugarIdGelge(this.id.getIdGelge()); // Seteamos el campo espejo
        if (sub.getId() != null && this.id != null) {
            sub.getId().setIdSicom(this.id.getIdSicom());
        }
    }

    @PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (this.fechaCreacion == null) this.fechaCreacion = ahora;
        if (this.fechaDesde == null) this.fechaDesde = ahora;
        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        }
    }

    // =========================================================================
    // IMPLEMENTACIÓN VERSIONABLE (CORREGIDA)
    // =========================================================================

    @Override
    public void setFechaHasta(Timestamp fecha) {
        if (this.id != null) {
            this.id.setFechaHasta(fecha);
        }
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
}