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
 * Entidad NoCabRubrFijo.
 * Cabecera que agrupa y gestiona los rubros de valor constante asignados 
 * a un colaborador bajo el esquema multi-tenant.
 */
@Entity
@Table(name="no_cab_rubr_fijo")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class NoCabRubrFijo implements Serializable, Versionable<NoCabRubrFijoPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private NoCabRubrFijoPK id;
    
    @Column(name="id_sisuc") private Integer idSisuc;
    @Column(name="id_gecon") private Integer idGecon;

    @Column(name="descripcion_nocrf", length = 250)
    private String descripcionNocrf;

    @Column(name="estado_nocrf", length = 3)
    private String estadoNocrf; // 'ACT', 'INA'

    @Temporal(TemporalType.DATE)
    @Column(name="fecha_siste_nocrf")
    private Date fechaSisteNocrf;

    // =========================================================================
    // AUDITORÍA (SCD TIPO 2)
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

    // Vinculación con el colaborador (GeContacto)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_gecon", referencedColumnName="id_gecon", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private GeContacto geContacto;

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

    // =========================================================================
    // RELACIONES @OneToMany (Colección de Detalles Fijos)
    // =========================================================================

    @OneToMany(mappedBy="noCabRubrFijo", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<NoDetRubrFijo> noDetRubrFijos;

    // =========================================================================
    // MÉTODOS HELPER (Sincronización Bidireccional)
    // =========================================================================

    public void addNoDetRubrFijo(NoDetRubrFijo detalle) {
        if (this.noDetRubrFijos == null) {
            this.noDetRubrFijos = new ArrayList<>();
        }
        this.noDetRubrFijos.add(detalle);
        detalle.setNoCabRubrFijo(this);
    }

    public void removeNoDetRubrFijo(NoDetRubrFijo detalle) {
        if (this.noDetRubrFijos != null) {
            this.noDetRubrFijos.remove(detalle);
            detalle.setNoCabRubrFijo(null);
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
        if (fechaSisteNocrf == null) fechaSisteNocrf = new Date();
        if (estadoNocrf == null) estadoNocrf = "ACT";
        
        if (id != null) {
            if (id.getFechaHasta() == null) {
                id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
            }
        }
    }
}