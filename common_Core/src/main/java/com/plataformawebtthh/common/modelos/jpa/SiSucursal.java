package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import jakarta.persistence.*;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.plataformawebtthh.common.dto.BaseCatalogoAuditoria;
import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.utils.CoreUtils;

import java.util.ArrayList;

// Librerías Lombok para limpieza de código
import lombok.*;

/**
 * Entidad central del sistema: SiSucursal.
 * Optimizada mediante Lombok para mejorar la legibilidad y mantenimiento.
 */
@Entity
@Table(name="si_sucursal")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class SiSucursal extends BaseCatalogoAuditoria implements Serializable, Versionable<SiSucursalPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private SiSucursalPK id;
    
    @Column(name="id_gelge")
    private Integer idGelge;

    @Column(name="nombre_sisuc", nullable = false, length = 150)
    private String nombreSisuc;

    @Column(name="codigo_establecimiento_sisuc", length = 5)
    private String codigoEstablecimientoSisuc;

    @Column(name="direccion_sisuc", length = 255)
    private String direccionSisuc;

    @Column(name="telefono_sisuc", length = 20)
    private String telefonoSisuc;

    @Column(name="correo_sisuc", length = 100)
    private String correoSisuc;

    @Column(name="es_matriz_sisuc")
    private Boolean esMatrizSisuc;

    @Column(name="activo_sisuc")
    private Boolean activoSisuc;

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

    // --- RELACIÓN CON COMPAÑÍA (TENANT) ---
    @JsonIgnore
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private SiCompania siCompania;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumns({
        @JoinColumn(name="id_gelge", referencedColumnName="id_gelge", insertable=false, updatable=false),
        @JoinColumn(name="id_sicom", referencedColumnName="id_sicom", insertable=false, updatable=false),
        @JoinColumn(name="fecha_hasta", referencedColumnName="fecha_hasta", insertable=false, updatable=false)
    })
    private GeLugarGeograf geLugarGeograf;

    // --- RELACIONES DE OTROS MÓDULOS (SUCURSAL COMO FILTRO) ---
    @Builder.Default
    @OneToMany(mappedBy="siSucursal") 
    private List<AsAsistencia> asAsistenciaList = new ArrayList<>();

    // Módulo GE (Generales)
    @Builder.Default
    @OneToMany(mappedBy="siSucursal")
    private List<GeContacto> geContactoList = new ArrayList<>();

    // Módulo SI (Sistema)
    @Builder.Default
    @OneToMany(mappedBy="siSucursal")
    private List<SiUsuario> siUsuarioList = new ArrayList<>();

    // --- RELACIONES BIDIRECCIONALES (LISTAS) ---
    // Agrupadas por módulos para mayor orden

    // Módulo AS (Asistencia)
    @OneToMany(mappedBy="siSucursal", cascade = CascadeType.ALL)
    private List<AsAsistencia> asAsistencias;
    @OneToMany(mappedBy="siSucursal")
    private List<AsCabHoraRota> asCabHoraRotas;
    @OneToMany(mappedBy="siSucursal")
    private List<AsCabPerfHora> asCabPerfHoras;
    @OneToMany(mappedBy="siSucursal")
    private List<AsCabResuAsi> asCabResuAsis;
    @OneToMany(mappedBy="siSucursal")
    private List<AsDetEmplRota> asDetEmplRotas;
    @OneToMany(mappedBy="siSucursal")
    private List<AsDetHoraPerf> asDetHoraPerfs;
    @OneToMany(mappedBy="siSucursal")
    private List<AsDetPerfRota> asDetPerfRotas;
    @OneToMany(mappedBy="siSucursal")
    private List<AsDetResuAsi> asDetResuAsis;
    @OneToMany(mappedBy="siSucursal")
    private List<AsDetaDiaPerf> asDetaDiaPerfs;
    @OneToMany(mappedBy="siSucursal")
    private List<AsEstadoAsisten> asEstadoAsistens;
    @OneToMany(mappedBy="siSucursal")
    private List<AsTipoAsistenc> asTipoAsistencs;
    @OneToMany(mappedBy="siSucursal")
    private List<AsTipoHora> asTipoHoras;

    // Módulo GE (Generales)
    @OneToMany(mappedBy="siSucursal")
    private List<GeContacto> geContactos;
    @OneToMany(mappedBy="siSucursal")
    private List<GeDiaSemana> geDiaSemanas;
    @OneToMany(mappedBy="siSucursal")
    private List<GeEstadoCivil> geEstadoCivils;
    @OneToMany(mappedBy="siSucursal")
    private List<GeFormaPago> geFormaPagos;
    @OneToMany(mappedBy="siSucursal")
    private List<GeGenero> geGeneros;
    @OneToMany(mappedBy="siSucursal")
    private List<GeLugarGeograf> geLugarGeografs;

    // Módulo NO (Nómina)
    @OneToMany(mappedBy="siSucursal")
    private List<NoCabRubrFijo> noCabRubrFijos;
    @OneToMany(mappedBy="siSucursal")
    private List<NoCabeceReport> noCabeceReports;
    @OneToMany(mappedBy="siSucursal")
    private List<NoCabeceraRol> noCabeceraRols;
    @OneToMany(mappedBy="siSucursal")
    private List<NoDetRubrFijo> noDetRubrFijos;
    @OneToMany(mappedBy="siSucursal")
    private List<NoDetaRolEmpl> noDetaRolEmpls;
    @OneToMany(mappedBy="siSucursal")
    private List<NoDetaRolRubr> noDetaRolRubrs;
    @OneToMany(mappedBy="siSucursal")
    private List<NoDetallReport> noDetallReports;
    @OneToMany(mappedBy="siSucursal")
    private List<NoEstadoRubro> noEstadoRubros;
    @OneToMany(mappedBy="siSucursal")
    private List<NoFormaCalculo> noFormaCalculos;
    @OneToMany(mappedBy="siSucursal")
    private List<NoRubro> noRubros;
    @OneToMany(mappedBy="siSucursal")
    private List<NoRubroContrat> noRubroContrats;
    @OneToMany(mappedBy="siSucursal")
    private List<NoTipoRol> noTipoRols;
    @OneToMany(mappedBy="siSucursal")
    private List<NoTipoRubro> noTipoRubros;

    // Módulo RH (Recursos Humanos)
    @OneToMany(mappedBy="siSucursal")
    private List<RhAusentismo> rhAusentismos;
    @OneToMany(mappedBy="siSucursal")
    private List<RhCaractEmplea> rhCaractEmpleas;
    @OneToMany(mappedBy="siSucursal")
    private List<RhCargo> rhCargos;
    @OneToMany(mappedBy="siSucursal")
    private List<RhCausaSalida> rhCausaSalidas;
    @OneToMany(mappedBy="siSucursal")
    private List<RhCondicion> rhCondicions;
    @OneToMany(mappedBy="siSucursal")
    private List<RhDetCaraEmpl> rhDetCaraEmpls;
    @OneToMany(mappedBy="siSucursal")
    private List<RhDetallAusent> rhDetallAusents;
    @OneToMany(mappedBy="siSucursal")
    private List<RhEstadoEmplea> rhEstadoEmpleas;
    @OneToMany(mappedBy="siSucursal")
    private List<RhEstrucOrgani> rhEstrucOrganis;
    @OneToMany(mappedBy="siSucursal")
    private List<RhMotivoAusent> rhMotivoAusents;
    @OneToMany(mappedBy="siSucursal")
    private List<RhSeguro> rhSeguros;
    @OneToMany(mappedBy="siSucursal")
    private List<RhTipoContrato> rhTipoContratos;
    @OneToMany(mappedBy="siSucursal")
    private List<RhTipoEmpleado> rhTipoEmpleados;
    @OneToMany(mappedBy="siSucursal")
    private List<RhTitulo> rhTitulos;

    // Módulo SI (Sistema)
    @OneToMany(mappedBy="siSucursal")
    private List<SiCampo> siCampos;
    @OneToMany(mappedBy="siSucursal")
    private List<SiDetallOpcion> siDetallOpcions;
    @OneToMany(mappedBy="siSucursal")
    private List<SiOpcion> siOpcions;
    @OneToMany(mappedBy="siSucursal")
    private List<SiPerfil> siPerfils;
    @OneToMany(mappedBy="siSucursal")
    private List<SiPerfilProce> siPerfilProces;
    @OneToMany(mappedBy="siSucursal")
    private List<SiUsuario> siUsuarios;

    // --- MÉTODOS HELPER (Sincronización Bidireccional) ---
    // Implementamos solo los más usados para no saturar. Ejemplo con Usuarios:

    public void addSiUsuario(SiUsuario usuario) {
        if (this.siUsuarios == null) this.siUsuarios = new ArrayList<>();
        this.siUsuarios.add(usuario);
        usuario.setSiSucursal(this);
    }

    public void removeSiUsuario(SiUsuario usuario) {
        if (this.siUsuarios != null) {
            this.siUsuarios.remove(usuario);
            usuario.setSiSucursal(null);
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
        if (this.esMatrizSisuc == null) this.esMatrizSisuc = false;
        if (this.activoSisuc == null) this.activoSisuc = true;
        if (this.id != null && this.id.getFechaHasta() == null) {
            this.id.setFechaHasta(CoreUtils.FECHA_MAXIMA);
        }
    }
}