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
 * Entidad RhTipoContrato.
 * Define las modalidades contractuales del sistema y su relación con rubros de nómina.
 */
@Entity
@Table(name="rh_tipo_contrato")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class RhTipoContrato extends BaseCatalogoAuditoria implements Serializable, Versionable<RhTipoContratoPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private RhTipoContratoPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL CONTRATO ---
    @Column(name="nombre_rhtco", nullable = false, length = 100)
    private String nombreRhtco;

    @Column(name="codigo_iess_rhtco", length = 10)
    private String codigoIessRhtco;

    // --- LÓGICA DE NEGOCIO ---
    @Column(name="tiene_fin_rhtco")
    private Boolean tieneFinRhtco;

    @Column(name="aplica_prueba_rhtco")
    private Boolean aplicaPruebaRhtco;

    @Column(name="paga_decimos_rhtco")
    private Boolean pagaDecimosRhtco;

    @Column(name="paga_fondo_reserva_rhtco")
    private Boolean pagaFondoReservaRhtco;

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

    // Relación con contactos asociados a este tipo de contrato
    @OneToMany(mappedBy="rhTipoContrato", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<GeContacto> geContactos;

    // Relación con los rubros configurados para este contrato (Módulo Nómina)
    @OneToMany(mappedBy="rhTipoContrato", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<NoRubroContrat> noRubroContrats;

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
    // MÉTODOS HELPER (Sincronización Bidireccional)
    // =========================================================================

    public void addGeContacto(GeContacto contacto) {
        if (this.geContactos == null) this.geContactos = new ArrayList<>();
        this.geContactos.add(contacto);
        contacto.setRhTipoContrato(this);
    }

    public void removeGeContacto(GeContacto contacto) {
        if (this.geContactos != null) {
            this.geContactos.remove(contacto);
            contacto.setRhTipoContrato(null);
        }
    }

    public void addNoRubroContrat(NoRubroContrat rubro) {
        if (this.noRubroContrats == null) this.noRubroContrats = new ArrayList<>();
        this.noRubroContrats.add(rubro);
        rubro.setRhTipoContrato(this);
    }

    public void removeNoRubroContrat(NoRubroContrat rubro) {
        if (this.noRubroContrats != null) {
            this.noRubroContrats.remove(rubro);
            rubro.setRhTipoContrato(null);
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
        
        // Inicialización de flags si vienen nulos
        if (this.tieneFinRhtco == null) this.tieneFinRhtco = false;
        if (this.aplicaPruebaRhtco == null) this.aplicaPruebaRhtco = true;
        if (this.pagaDecimosRhtco == null) this.pagaDecimosRhtco = true;
        if (this.pagaFondoReservaRhtco == null) this.pagaFondoReservaRhtco = true;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}