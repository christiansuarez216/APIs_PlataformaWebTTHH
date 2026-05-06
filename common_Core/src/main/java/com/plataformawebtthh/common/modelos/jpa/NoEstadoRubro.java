package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.plataformawebtthh.common.dto.BaseCatalogoAuditoria;
import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad NoEstadoRubro.
 * Define los estados posibles de un rubro (Activo, Inactivo, Suspendido)
 * para controlar su participación en los procesos de cálculo de nómina.
 */
@Entity
@Table(name="no_estado_rubro")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class NoEstadoRubro extends BaseCatalogoAuditoria implements Serializable, Versionable<NoEstadoRubroPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private NoEstadoRubroPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL ESTADO ---
    @Column(name="nombre_noeru", nullable = false, length = 50)
    private String nombreNoeru;

    @Column(name="permite_calculo_noeru")
    private Boolean permiteCalculoNoeru; // ¿El motor lo ignora o lo suma?

    @Column(name="solo_lectura_noeru")
    private Boolean soloLecturaNoeru; // Bloqueo para estados base del sistema

    @Column(name="color_hex_noeru", length = 7)
    private String colorHexNoeru; // Estética para Blazor

    // --- AUDITORÍA Y VERSIONES ---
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

    // Relación bi-direccional con los Rubros que tienen este estado
    @OneToMany(mappedBy="noEstadoRubro")
    private List<NoRubro> noRubros;

    // =========================================================================
    // MÉTODOS HELPER (Sincronización Bidireccional)
    // =========================================================================

    public void addNoRubro(NoRubro noRubro) {
        if (this.noRubros == null) {
            this.noRubros = new ArrayList<>();
        }
        this.noRubros.add(noRubro);
        noRubro.setNoEstadoRubro(this);
    }

    public void removeNoRubro(NoRubro noRubro) {
        if (this.noRubros != null) {
            this.noRubros.remove(noRubro);
            noRubro.setNoEstadoRubro(null);
        }
    }

	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (this.id != null) this.id.setFechaHasta(fecha);
	}
	
	@PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (this.fechaCreacion == null) this.fechaCreacion = ahora;
        if (this.fechaDesde == null) this.fechaDesde = ahora;
        
        if (this.permiteCalculoNoeru == null) this.permiteCalculoNoeru = true;
        if (this.soloLecturaNoeru == null) this.soloLecturaNoeru = false;
        if (this.colorHexNoeru == null) this.colorHexNoeru = "#343a40";

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}