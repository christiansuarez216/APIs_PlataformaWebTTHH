package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.math.BigDecimal;
import java.util.Date;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.utils.CoreUtils;

import java.util.ArrayList;
import lombok.*;

/**
 * Entidad GeContacto.
 * Representa el núcleo del sistema: el Empleado/Contacto.
 * Consolida la información personal, laboral, organizacional y prestacional.
 */
@Entity
@Table(name="ge_contacto")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class GeContacto implements Serializable, Versionable<GeContactoPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private GeContactoPK id;

    // --- ATRIBUTOS DE IDENTIDAD Y CONTACTO ---
    @Column(name="id_sisuc") private Integer idSisuc;
    @Column(name="id_gegen") private Integer idGegen;
    @Column(name="id_geeci") private Integer idGeeci;
    @Column(name="id_rheem") private Integer idRheem;
    @Column(name="id_rhtco") private Integer idRhtco;
    @Column(name="id_rhcar") private Integer idRhcar;
    @Column(name="id_rheor") private Integer idRheor;
    @Column(name="id_notro") private Integer idNotro;
    @Column(name="id_rhtem") private Integer idRhtem;
    @Column(name="id_rhseg") private Integer idRhseg;
    @Column(name="id_gefpg") private Integer idGefpg;
    @Column(name="id_ascph") private Integer idAscph;
    @Column(name="id_rhtit") private Integer idRhtit;
    @Column(name="id_rhcon") private Integer idRhcon;
    @Column(name="id_gelge") private Integer idGelge;
    @Column(name="id_siusu") private Integer idSiusu;
    @Column(name="id_rhcsa") private Integer idRhcsa;

    // =========================================================================
    // DATOS DE IDENTIDAD Y CONTACTO
    // =========================================================================
    @Column(name="identificac_gecon", nullable = false, length = 20)
    private String identificacGecon;

    @Column(name="nombre_gecon", nullable = false, length = 100)
    private String nombreGecon;

    @Column(name="apellido_gecon", nullable = false, length = 100)
    private String apellidoGecon;

    @Column(name="nombr_compl_gecon", insertable = false, updatable = false)
    private String nombrComplGecon;

    @Column(name="telefono_gecon", length = 50)
    private String telefonoGecon;

    @Column(name="correo_gecon", length = 100)
    private String correoGecon;

    @Column(name="sector_gecon", length = 100)
    private String sectorGecon;

    @Column(name="foto_gecon", columnDefinition = "TEXT")
    private String fotoGecon;
    
    @Column(name="movil_gecon", length = 50)
    private String movilGecon;

    @Column(name="calle_gecon", length = 255)
    private String calleGecon;

    // =========================================================================
    // DATOS LABORALES, ECONÓMICOS Y SALUD
    // =========================================================================
    @Column(name="sueldo_gecon", precision = 13, scale = 2)
    private BigDecimal sueldoGecon;

    @Column(name="porce_disca_gecon", precision = 5, scale = 2)
    private BigDecimal porceDiscaGecon;

    @Column(name="alterno_gecon", length = 50)
    private String alternoGecon; // Código para Biométrico

    @Column(name="fecha_ingre_gecon", nullable = false)
    private Date fechaIngreGecon;

    @Column(name="fecha_nacim_gecon")
    private Date fechaNacimGecon;

    @Column(name="fecha_salid_gecon")
    private Date fechaSalidGecon;

    // =========================================================================
    // AUDITORÍA Y CONTROL
    // =========================================================================
    @Column(name="fecha_siste_gecon")
    private Timestamp fechaSisteGecon;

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
    // RELACIONES @ManyToOne (Catálogos y Estructura con Multitenancy)
    // =========================================================================

    // 1. Ubicación y Estructura Organizacional
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_sisuc", referencedColumnName="id_sisuc", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiSucursal siSucursal;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_rheor", referencedColumnName="id_rheor", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private RhEstrucOrgani rhEstrucOrgani;

    // 2. Datos Laborales (Cargo y Condición)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_rhcar", referencedColumnName="id_rhcar", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private RhCargo rhCargo;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_rhcon", referencedColumnName="id_rhcon", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private RhCondicion rhCondicion;

    // 3. Tipos y Estados de Empleado
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_rheem", referencedColumnName="id_rheem", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private RhEstadoEmplea rhEstadoEmplea;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_rhtem", referencedColumnName="id_rhtem", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private RhTipoEmpleado rhTipoEmpleado;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_rhtco", referencedColumnName="id_rhtco", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private RhTipoContrato rhTipoContrato;

    // 4. Datos Personales (Género y Estado Civil)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_gegen", referencedColumnName="id_gegen", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private GeGenero geGenero;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_geeci", referencedColumnName="id_geeci", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private GeEstadoCivil geEstadoCivil;

    // 5. Otros Catálogos (Título, Pago, Seguro, Lugar)
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_rhtit", referencedColumnName="id_rhtit", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private RhTitulo rhTitulo;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_gefpg", referencedColumnName="id_gefpg", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private GeFormaPago geFormaPago;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_rhseg", referencedColumnName="id_rhseg", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private RhSeguro rhSeguro;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="id_gelge", referencedColumnName="id_gelge", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private GeLugarGeograf geLugarGeogra;

    // 6. Relación con la Compañía General
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiCompania siCompania;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_notro", referencedColumnName="id_notro", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private NoTipoRol noTipoRol;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_ascph", referencedColumnName="id_ascph", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private AsCabPerfHora asCabPerfHora;

    

    // =========================================================================
    // COLECCIONES @OneToMany
    // =========================================================================

    @OneToMany(mappedBy="geContacto", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<AsAsistencia> asAsistencias = new ArrayList<>();

    @OneToMany(mappedBy="geContacto", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<NoDetaRolEmpl> noDetaRolEmpls = new ArrayList<>();

    @OneToMany(mappedBy="geContacto", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<RhAusentismo> rhAusentismos = new ArrayList<>();

    @OneToMany(mappedBy="geContacto", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<RhDetCaraEmpl> rhDetCaraEmpls = new ArrayList<>();

    @OneToMany(mappedBy="geContacto", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<NoCabRubrFijo> noCabRubrFijos = new ArrayList<>();

    // =========================================================================
    // MÉTODOS HELPER (Sincronización Bidireccional)
    // =========================================================================

    public void addAsAsistencia(AsAsistencia item) {
        this.asAsistencias.add(item);
        item.setGeContacto(this);
    }
    public void removeAsAsistencia(AsAsistencia item) {
        if (item != null) {
            this.asAsistencias.remove(item);
            item.setGeContacto(null);
        }
    }

    public void addNoDetaRolEmpl(NoDetaRolEmpl item) {
        this.noDetaRolEmpls.add(item);
        item.setGeContacto(this);
    }
    public void removeNoDetaRolEmpl(NoDetaRolEmpl item) {
        if (item != null) {
            this.noDetaRolEmpls.remove(item);
            item.setGeContacto(null);
        }
    }

    public void addRhAusentismo(RhAusentismo item) {
        this.rhAusentismos.add(item);
        item.setGeContacto(this);
    }
    public void removeRhAusentismo(RhAusentismo item) {
        if (item != null) {
            this.rhAusentismos.remove(item);
            item.setGeContacto(null);
        }
    }

    public void addRhDetCaraEmpl(RhDetCaraEmpl item) {
        this.rhDetCaraEmpls.add(item);
        item.setGeContacto(this);
    }
    public void removeRhDetCaraEmpl(RhDetCaraEmpl item) {
        if (item != null) {
            this.rhDetCaraEmpls.remove(item);
            item.setGeContacto(null);
        }
    }

    public void addNoCabRubrFijo(NoCabRubrFijo item) {
        this.noCabRubrFijos.add(item);
        item.setGeContacto(this);
    }
    public void removeNoCabRubrFijo(NoCabRubrFijo item) {
        if (item != null) {
            this.noCabRubrFijos.remove(item);
            item.setGeContacto(null);
        }
    }
    @Override public void setFechaHasta(Timestamp f) { if (id != null) id.setFechaHasta(f); }
    @Override public void setFechaModificacion(Timestamp f) { this.fechaModificacion = f; }
    @Override public void setUsuModificacion(String u) { this.usuModificacion = u; }
    
    @PrePersist
    protected void onCreate() {
        Timestamp ahora = Timestamp.valueOf(LocalDateTime.now());
        if (fechaCreacion == null) fechaCreacion = ahora;
        if (fechaDesde == null) fechaDesde = ahora;
        if (fechaSisteGecon == null) fechaSisteGecon = ahora;
        
        if (id != null && id.getFechaHasta() == null) {
            id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        }
    }
}