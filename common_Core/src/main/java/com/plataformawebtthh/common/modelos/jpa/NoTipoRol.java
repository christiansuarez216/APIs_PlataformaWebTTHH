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
 * Entidad NoTipoRol.
 * Centraliza la lógica de periodos de pago y sus relaciones con asistencia y personal.
 */
@Entity
@Table(name="no_tipo_rol")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class NoTipoRol extends BaseCatalogoAuditoria implements Serializable, Versionable<NoTipoRolPK> {
    
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private NoTipoRolPK id;

    @Column(name="id_sisuc")
    private Integer idSisuc;

    // --- DATOS DEL PROCESO ---
    @Column(name="nombre_notro", nullable = false, length = 100)
    private String nombreNotro;

    @Column(name="codigo_notro", length = 10)
    private String codigoNotro;

    // --- LÓGICA DE NEGOCIO ---
    @Column(name="es_nomina_normal")
    private Boolean esNominaNormal; // True: Sueldos/Leyes, False: Bonos/Especiales

    @Column(name="aplica_prestamos")
    private Boolean aplicaPrestamos; // ¿Descontar cuotas de préstamos en este rol?

    @Column(name="meses_calculo_notro")
    private Integer mesesCalculoNotro; // 1 para mensual, 12 para acumulados anuales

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

    @OneToMany(mappedBy="noTipoRol", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<AsCabResuAsi> asCabResuAsis;

    @OneToMany(mappedBy="noTipoRol")
    private List<GeContacto> geContactos;

    @OneToMany(mappedBy="noTipoRol", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<NoCabeceraRol> noCabeceraRols;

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
    // MÉTODOS HELPER (Sincronización Bidireccional Completa)
    // =========================================================================

    // --- Gestión de AsCabResuAsi ---
    public void addAsCabResuAsi(AsCabResuAsi asCabResuAsi) {
        if (this.asCabResuAsis == null) this.asCabResuAsis = new ArrayList<>();
        this.asCabResuAsis.add(asCabResuAsi);
        asCabResuAsi.setNoTipoRol(this);
    }

    public void removeAsCabResuAsi(AsCabResuAsi asCabResuAsi) {
        if (this.asCabResuAsis != null) {
            this.asCabResuAsis.remove(asCabResuAsi);
            asCabResuAsi.setNoTipoRol(null);
        }
    }

    // --- Gestión de GeContacto ---
    public void addGeContacto(GeContacto geContacto) {
        if (this.geContactos == null) this.geContactos = new ArrayList<>();
        this.geContactos.add(geContacto);
        geContacto.setNoTipoRol(this);
    }

    public void removeGeContacto(GeContacto geContacto) {
        if (this.geContactos != null) {
            this.geContactos.remove(geContacto);
            geContacto.setNoTipoRol(null);
        }
    }

    // --- Gestión de NoCabeceraRol ---
    public void addNoCabeceraRol(NoCabeceraRol noCabeceraRol) {
        if (this.noCabeceraRols == null) this.noCabeceraRols = new ArrayList<>();
        this.noCabeceraRols.add(noCabeceraRol);
        noCabeceraRol.setNoTipoRol(this);
    }

    public void removeNoCabeceraRol(NoCabeceraRol noCabeceraRol) {
        if (this.noCabeceraRols != null) {
            this.noCabeceraRols.remove(noCabeceraRol);
            noCabeceraRol.setNoTipoRol(null);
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
        
        // Defaults para el motor
        if (this.esNominaNormal == null) this.esNominaNormal = true;
        if (this.aplicaPrestamos == null) this.aplicaPrestamos = true;
        if (this.mesesCalculoNotro == null) this.mesesCalculoNotro = 1;

        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
}