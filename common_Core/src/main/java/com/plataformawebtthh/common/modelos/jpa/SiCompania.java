package com.plataformawebtthh.common.modelos.jpa;

import java.io.Serializable;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.List;

import com.plataformawebtthh.common.interfaces.Versionable;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;

import java.util.ArrayList;
import jakarta.persistence.*;
import lombok.*;

/**
 * ENTIDAD MAESTRA TOTAL - SiCompania
 * Implementación integral de todos los módulos (SI, AS, GE, NO, RH).
 * Maneja Multi-tenancy y Versionamiento Histórico (SCD Tipo 2).
 */
@Entity
@Table(name="si_compania")
@Getter 
@Setter 
@NoArgsConstructor 
@AllArgsConstructor 
@Builder
public class SiCompania implements Serializable, Versionable<SiCompaniaPK> {
    private static final long serialVersionUID = 1L;

    @EmbeddedId
    private SiCompaniaPK id;

    // --- DATOS LEGALES Y COMERCIALES ---
    @Column(name="nombre_sicom", nullable = false, length = 150)
    private String nombreSicom;

    @Column(name="nombre_comercial_sicom", length = 150)
    private String nombreComercialSicom;

    @Column(name="ruc_sicom", nullable = false, length = 15)
    private String rucSicom;

    @Column(name="direccion_sicom", length = 255)
    private String direccionSicom;

    @Column(name="telefono_sicom", length = 20)
    private String telefonoSicom;

    @Column(name="correo_sicom", length = 100)
    private String correoSicom;

    @Column(name="web_sicom", length = 100)
    private String webSicom;

    @Column(name="representante_legal_sicom", length = 150)
    private String representanteLegalSicom;

    @Column(name="path_logo_sicom", length = 255)
    private String pathLogoSicom;

    @Builder.Default
    @Column(name="activo_sicom")
    private Boolean activoSicom = true;

    // --- AUDITORÍA TÉCNICA ---
    @Column(name="fecha_creacion", updatable = false)
    private Timestamp fechaCreacion;

    @Column(name="usu_creacion", updatable = false, length = 50)
    private String usuCreacion;

    @Column(name="fecha_modificacion")
    private Timestamp fechaModificacion;

    @Column(name="usu_modificacion", length = 50)
    private String usuModificacion;

    @Column(name="fecha_desde", nullable = false)
    private Timestamp fechaDesde;

    // =========================================================================
    // RELACIONES DE TODOS LOS MÓDULOS
    // =========================================================================

    // --- SI (SISTEMA) ---
    @Builder.Default
    @OneToMany(mappedBy="siCompania", cascade = CascadeType.ALL, orphanRemoval = true) 
    private List<SiSucursal> siSucursales = new ArrayList<>();

    @Builder.Default
    @OneToMany(mappedBy="siCompania") private List<SiUsuario> siUsuarios = new ArrayList<>();
    
    @Builder.Default
    @OneToMany(mappedBy="siCompania") private List<SiPerfil> siPerfiles = new ArrayList<>();
    
    @Builder.Default
    @OneToMany(mappedBy="siCompania") private List<SiOpcion> siOpciones = new ArrayList<>();
    
    @Builder.Default
    @OneToMany(mappedBy="siCompania") private List<SiDetallOpcion> siDetallOpciones = new ArrayList<>();
    
    @Builder.Default
    @OneToMany(mappedBy="siCompania") private List<SiCampo> siCampos = new ArrayList<>();
    
    @Builder.Default
    @OneToMany(mappedBy="siCompania") private List<SiPerfilProce> siPerfilProces = new ArrayList<>();

    // --- AS (ASISTENCIA) ---
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<AsAsistencia> asAsistencias = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<AsCabHoraRota> asCabHoraRotas = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<AsCabPerfHora> asCabPerfHoras = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<AsCabResuAsi> asCabResuAsis = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<AsDetEmplRota> asDetEmplRotas = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<AsDetHoraPerf> asDetHoraPerfs = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<AsDetPerfRota> asDetPerfRotas = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<AsDetResuAsi> asDetResuAsis = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<AsDetaDiaPerf> asDetaDiaPerfs = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<AsEstadoAsisten> asEstadoAsistencias = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<AsTipoAsistenc> asTipoAsistencias = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<AsTipoHora> asTipoHoras = new ArrayList<>();

    // --- GE (GENERAL) ---
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<GeContacto> geContactos = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<GeDiaSemana> geDiaSemanas = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<GeEstadoCivil> geEstadoCiviles = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<GeFormaPago> geFormaPagos = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<GeGenero> geGeneros = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<GeLugarGeograf> geLugarGeograficos = new ArrayList<>();

    // --- NO (NÓMINA) ---
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoCabRubrFijo> noCabRubrFijos = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoCabeceReport> noCabeceReportes = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoCabeceraRol> noCabeceraRoles = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoDetRubrFijo> noDetRubrFijos = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoDetaRolEmpl> noDetaRolEmpleados = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoDetaRolRubr> noDetaRolRubros = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoDetallReport> noDetallReportes = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoEstadoRubro> noEstadoRubros = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoFormaCalculo> noFormaCalculos = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoRubro> noRubros = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoRubroContrat> noRubroContratos = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoTipoRol> noTipoRoles = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<NoTipoRubro> noTipoRubros = new ArrayList<>();

    // --- RH (RECURSOS HUMANOS) ---
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhAusentismo> rhAusentismos = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhCaractEmplea> rhCaractEmpleados = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhCargo> rhCargos = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhCausaSalida> rhCausaSalidas = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhCondicion> rhCondiciones = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhDetCaraEmpl> rhDetCaraEmpleados = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhDetallAusent> rhDetallAusentismos = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhEstadoEmplea> rhEstadoEmpleados = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhEstrucOrgani> rhEstrucOrganicas = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhMotivoAusent> rhMotivoAusentismos = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhSeguro> rhSeguros = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhTipoContrato> rhTipoContratos = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhTipoEmpleado> rhTipoEmpleados = new ArrayList<>();
    @Builder.Default @OneToMany(mappedBy="siCompania") private List<RhTitulo> rhTitulos = new ArrayList<>();

    // =========================================================================
    // MÉTODOS HELPER (ADDS Y REMOVES COMPLETOS)
    // =========================================================================

    // SI - Módulo
    public void addSiSucursal(SiSucursal s) { this.siSucursales.add(s); s.setSiCompania(this); }
    public void removeSiSucursal(SiSucursal s) { this.siSucursales.remove(s); s.setSiCompania(null); }

    public void addSiUsuario(SiUsuario u) { this.siUsuarios.add(u); u.setSiCompania(this); }
    public void removeSiUsuario(SiUsuario u) { this.siUsuarios.remove(u); u.setSiCompania(null); }

    public void addSiPerfil(SiPerfil p) { this.siPerfiles.add(p); p.setSiCompania(this); }
    public void removeSiPerfil(SiPerfil p) { this.siPerfiles.remove(p); p.setSiCompania(null); }
    
    public void addSiOpcion(SiOpcion o) { if (siOpciones == null) siOpciones = new ArrayList<>(); siOpciones.add(o); o.setSiCompania(this); }
    public void removeSiOpcion(SiOpcion o) { if (siOpciones != null) { siOpciones.remove(o); o.setSiCompania(null); } }

    // AS - Módulo
    public void addAsAsistencia(AsAsistencia a) { this.asAsistencias.add(a); a.setSiCompania(this); }
    public void removeAsAsistencia(AsAsistencia a) { this.asAsistencias.remove(a); a.setSiCompania(null); }

    public void addAsCabHoraRota(AsCabHoraRota c) { this.asCabHoraRotas.add(c); c.setSiCompania(this); }
    public void removeAsCabHoraRota(AsCabHoraRota c) { this.asCabHoraRotas.remove(c); c.setSiCompania(null); }
    
    public void addAsTipoHora(AsTipoHora t) { if (asTipoHoras == null) asTipoHoras = new ArrayList<>(); asTipoHoras.add(t); t.setSiCompania(this); }
    public void removeAsTipoHora(AsTipoHora t) { if (asTipoHoras != null) { asTipoHoras.remove(t); t.setSiCompania(null); } }
    
    // GE - Módulo
    public void addGeContacto(GeContacto gc) { this.geContactos.add(gc); gc.setSiCompania(this); }
    public void removeGeContacto(GeContacto gc) { this.geContactos.remove(gc); gc.setSiCompania(null); }

    public void addGeLugarGeograf(GeLugarGeograf l) { this.geLugarGeograficos.add(l); l.setSiCompania(this); }
    public void removeGeLugarGeograf(GeLugarGeograf l) { this.geLugarGeograficos.remove(l); l.setSiCompania(null); }

    // NO - Módulo
    public void addNoCabeceraRol(NoCabeceraRol r) { this.noCabeceraRoles.add(r); r.setSiCompania(this); }
    public void removeNoCabeceraRol(NoCabeceraRol r) { this.noCabeceraRoles.remove(r); r.setSiCompania(null); }

    public void addNoRubro(NoRubro rb) { this.noRubros.add(rb); rb.setSiCompania(this); }
    public void removeNoRubro(NoRubro rb) { this.noRubros.remove(rb); rb.setSiCompania(null); }
    
    public void addNoTipoRol(NoTipoRol tr) { if (noTipoRoles == null) noTipoRoles = new ArrayList<>(); noTipoRoles.add(tr); tr.setSiCompania(this); }
    public void removeNoTipoRol(NoTipoRol tr) { if (noTipoRoles != null) { noTipoRoles.remove(tr); tr.setSiCompania(null); } }

    // RH - Módulo
    public void addRhCargo(RhCargo c) { this.rhCargos.add(c); c.setSiCompania(this); }
    public void removeRhCargo(RhCargo c) { this.rhCargos.remove(c); c.setSiCompania(null); }

    public void addRhEstrucOrgani(RhEstrucOrgani e) { this.rhEstrucOrganicas.add(e); e.setSiCompania(this); }
    public void removeRhEstrucOrgani(RhEstrucOrgani e) { this.rhEstrucOrganicas.remove(e); e.setSiCompania(null); }
    
    public void addRhTipoContrato(RhTipoContrato tc) { if (rhTipoContratos == null) rhTipoContratos = new ArrayList<>(); rhTipoContratos.add(tc); tc.setSiCompania(this); }
    public void removeRhTipoContrato(RhTipoContrato tc) { if (rhTipoContratos != null) { rhTipoContratos.remove(tc); tc.setSiCompania(null); } }

    public void addRhEstadoEmplea(RhEstadoEmplea ee) { if (rhEstadoEmpleados == null) rhEstadoEmpleados = new ArrayList<>(); rhEstadoEmpleados.add(ee); ee.setSiCompania(this); }
    public void removeRhEstadoEmplea(RhEstadoEmplea ee) { if (rhEstadoEmpleados != null) { rhEstadoEmpleados.remove(ee); ee.setSiCompania(null); } }

    public void addRhSeguro(RhSeguro s) { if (rhSeguros == null) rhSeguros = new ArrayList<>(); rhSeguros.add(s); s.setSiCompania(this); }
    public void removeRhSeguro(RhSeguro s) { if (rhSeguros != null) { rhSeguros.remove(s); s.setSiCompania(null); } }


    // =========================================================================
    // CALLBACKS DE PERSISTENCIA
    // =========================================================================
    @PrePersist
    protected void onCreate() {
        this.fechaCreacion = Timestamp.valueOf(LocalDateTime.now());
        this.fechaDesde = Timestamp.valueOf(LocalDateTime.now());
        if (this.id != null && this.id.getFechaHasta() == null) {
            // Seteo de la fecha infinita por defecto para SCD Tipo 2
            this.id.setFechaHasta(Timestamp.valueOf(RepositoriosEntidades.FECHA_ETERNA));
        }
    }
	@Override
	public void setFechaHasta(Timestamp fecha) {
		if (this.id != null) {
            this.id.setFechaHasta(fecha);
        }
	}
	@Override
	public void setFechaDesde(Timestamp fecha) {
		if (this.id != null) {
            this.setFechaDesde(fecha);
        }
	}
	@Override
	public void setFechaModificacion(Timestamp fecha) {
		if (this.id != null) {
            this.setFechaModificacion(fecha);
        }
	}
}