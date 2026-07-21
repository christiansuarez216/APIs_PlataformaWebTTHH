/**
 * 
 */
package com.plataformawebtthh.servicios.impl;

import java.sql.Timestamp;
import java.util.List;

import com.plataformawebtthh.common.dto.BaseCatalogo;
import com.plataformawebtthh.common.modelos.jpa.AsCabPerfHora;
import com.plataformawebtthh.common.modelos.jpa.AsCabPerfHoraPK;
import com.plataformawebtthh.common.modelos.jpa.AsEstadoAsisten;
import com.plataformawebtthh.common.modelos.jpa.AsEstadoAsistenPK;
import com.plataformawebtthh.common.modelos.jpa.AsTipoAsistenc;
import com.plataformawebtthh.common.modelos.jpa.AsTipoAsistencPK;
import com.plataformawebtthh.common.modelos.jpa.AsTipoHora;
import com.plataformawebtthh.common.modelos.jpa.AsTipoHoraPK;
import com.plataformawebtthh.common.modelos.jpa.GeDiaSemana;
import com.plataformawebtthh.common.modelos.jpa.GeDiaSemanaPK;
import com.plataformawebtthh.common.modelos.jpa.GeEstadoCivil;
import com.plataformawebtthh.common.modelos.jpa.GeEstadoCivilPK;
import com.plataformawebtthh.common.modelos.jpa.GeFormaPago;
import com.plataformawebtthh.common.modelos.jpa.GeFormaPagoPK;
import com.plataformawebtthh.common.modelos.jpa.GeGenero;
import com.plataformawebtthh.common.modelos.jpa.GeGeneroPK;
import com.plataformawebtthh.common.modelos.jpa.GeLugarGeograf;
import com.plataformawebtthh.common.modelos.jpa.GeLugarGeografPK;
import com.plataformawebtthh.common.modelos.jpa.NoEstadoRubro;
import com.plataformawebtthh.common.modelos.jpa.NoEstadoRubroPK;
import com.plataformawebtthh.common.modelos.jpa.NoFormaCalculo;
import com.plataformawebtthh.common.modelos.jpa.NoFormaCalculoPK;
import com.plataformawebtthh.common.modelos.jpa.NoRubro;
import com.plataformawebtthh.common.modelos.jpa.NoRubroPK;
import com.plataformawebtthh.common.modelos.jpa.NoTipoRol;
import com.plataformawebtthh.common.modelos.jpa.NoTipoRolPK;
import com.plataformawebtthh.common.modelos.jpa.NoTipoRubro;
import com.plataformawebtthh.common.modelos.jpa.NoTipoRubroPK;
import com.plataformawebtthh.common.modelos.jpa.RhCaractEmplea;
import com.plataformawebtthh.common.modelos.jpa.RhCaractEmpleaPK;
import com.plataformawebtthh.common.modelos.jpa.RhCargo;
import com.plataformawebtthh.common.modelos.jpa.RhCargoPK;
import com.plataformawebtthh.common.modelos.jpa.RhCausaSalida;
import com.plataformawebtthh.common.modelos.jpa.RhCausaSalidaPK;
import com.plataformawebtthh.common.modelos.jpa.RhCondicion;
import com.plataformawebtthh.common.modelos.jpa.RhCondicionPK;
import com.plataformawebtthh.common.modelos.jpa.RhEstadoEmplea;
import com.plataformawebtthh.common.modelos.jpa.RhEstadoEmpleaPK;
import com.plataformawebtthh.common.modelos.jpa.RhEstrucOrgani;
import com.plataformawebtthh.common.modelos.jpa.RhEstrucOrganiPK;
import com.plataformawebtthh.common.modelos.jpa.RhMotivoAusent;
import com.plataformawebtthh.common.modelos.jpa.RhMotivoAusentPK;
import com.plataformawebtthh.common.modelos.jpa.RhSeguro;
import com.plataformawebtthh.common.modelos.jpa.RhSeguroPK;
import com.plataformawebtthh.common.modelos.jpa.RhTipoContrato;
import com.plataformawebtthh.common.modelos.jpa.RhTipoContratoPK;
import com.plataformawebtthh.common.modelos.jpa.RhTipoEmpleado;
import com.plataformawebtthh.common.modelos.jpa.RhTipoEmpleadoPK;
import com.plataformawebtthh.common.modelos.jpa.RhTitulo;
import com.plataformawebtthh.common.modelos.jpa.RhTituloPK;
import com.plataformawebtthh.common.modelos.jpa.SiSucursal;
import com.plataformawebtthh.common.modelos.jpa.SiSucursalPK;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.repository.NoRepositoryBean;
import org.springframework.stereotype.Repository;

/**
 * Interfaz base para todos los repositorios de catálogos.
 * 
 * @param <T>  El tipo de entidad (ej. RhCargo, GeGenero)
 * @param <ID> El tipo de la clave primaria (ej. RhCargoPK, Integer)
 */
@NoRepositoryBean
public interface CatalogoServiceImpl<T extends BaseCatalogo, ID> extends JpaRepository<T, ID> {

	// Ahora solo espera 2 parámetros: idSicom y la fecha
	List<T> findByIdSicomAndFechaHastaGreaterThan(Integer idSicom, Timestamp fecha);

}

//=============================================================================
//1. MÓDULO DE TALENTO HUMANO (RH)
//=============================================================================

@Repository("rhCargoRepositorio")
interface RhCargoRepositorio extends CatalogoServiceImpl<RhCargo, RhCargoPK> {
}

@Repository("rhTipoContratoRepositorio")
interface RhTipoContratoRepositorio extends CatalogoServiceImpl<RhTipoContrato, RhTipoContratoPK> {
}

@Repository("rhTipoEmpleadoRepositorio")
interface RhTipoEmpleadoRepositorio extends CatalogoServiceImpl<RhTipoEmpleado, RhTipoEmpleadoPK> {
}

@Repository("rhEstadoEmpleaRepositorio")
interface RhEstadoEmpleaRepositorio extends CatalogoServiceImpl<RhEstadoEmplea, RhEstadoEmpleaPK> {
}

@Repository("rhTituloRepositorio")
interface RhTituloRepositorio extends CatalogoServiceImpl<RhTitulo, RhTituloPK> {
}

@Repository("rhCausaSalidaRepositorio")
interface RhCausaSalidaRepositorio extends CatalogoServiceImpl<RhCausaSalida, RhCausaSalidaPK> {
}

@Repository("rhCondicionRepositorio")
interface RhCondicionRepositorio extends CatalogoServiceImpl<RhCondicion, RhCondicionPK> {
}

@Repository("rhEstrucOrganiRepositorio")
interface RhEstrucOrganiRepositorio extends CatalogoServiceImpl<RhEstrucOrgani, RhEstrucOrganiPK> {
}

@Repository("rhMotivoAusentRepositorio")
interface RhMotivoAusentRepositorio extends CatalogoServiceImpl<RhMotivoAusent, RhMotivoAusentPK> {
}

@Repository("rhSeguroRepositorio")
interface RhSeguroRepositorio extends CatalogoServiceImpl<RhSeguro, RhSeguroPK> {
}

@Repository("rhCaractEmpleaRepositorio")
interface RhCaractEmpleaRepositorio extends CatalogoServiceImpl<RhCaractEmplea, RhCaractEmpleaPK> {
}

//=============================================================================
//2. MÓDULO DE NÓMINA (NO)
//=============================================================================

@Repository("noTipoRolRepositorio")
interface NoTipoRolRepositorio extends CatalogoServiceImpl<NoTipoRol, NoTipoRolPK> {
}

@Repository("noTipoRubroRepositorio")
interface NoTipoRubroRepositorio extends CatalogoServiceImpl<NoTipoRubro, NoTipoRubroPK> {
}

@Repository("noEstadoRubroRepositorio")
interface NoEstadoRubroRepositorio extends CatalogoServiceImpl<NoEstadoRubro, NoEstadoRubroPK> {
}

@Repository("noFormaCalculoRepositorio")
interface NoFormaCalculoRepositorio extends CatalogoServiceImpl<NoFormaCalculo, NoFormaCalculoPK> {
}

@Repository("noRubroRepositorio")
interface NoRubroRepositorio extends CatalogoServiceImpl<NoRubro, NoRubroPK> {
}

//=============================================================================
//3. MÓDULO DE GESTIÓN GENERAL (GE)
//=============================================================================

@Repository("geGeneroRepositorio")
interface GeGeneroRepositorio extends CatalogoServiceImpl<GeGenero, GeGeneroPK> {
}

@Repository("geEstadoCivilRepositorio")
interface GeEstadoCivilRepositorio extends CatalogoServiceImpl<GeEstadoCivil, GeEstadoCivilPK> {
}

@Repository("geDiaSemanaRepositorio")
interface GeDiaSemanaRepositorio extends CatalogoServiceImpl<GeDiaSemana, GeDiaSemanaPK> {
}

@Repository("geFormaPagoRepositorio")
interface GeFormaPagoRepositorio extends CatalogoServiceImpl<GeFormaPago, GeFormaPagoPK> {
}

@Repository("geLugarGeografRepositorio")
interface GeLugarGeografRepositorio extends CatalogoServiceImpl<GeLugarGeograf, GeLugarGeografPK> {
}

//=============================================================================
//4. MÓDULO DE ASISTENCIA (AS)
//=============================================================================

@Repository("asTipoAsistencRepositorio")
interface AsTipoAsistencRepositorio extends CatalogoServiceImpl<AsTipoAsistenc, AsTipoAsistencPK> {
}

@Repository("asEstadoAsistenRepositorio")
interface AsEstadoAsistenRepositorio extends CatalogoServiceImpl<AsEstadoAsisten, AsEstadoAsistenPK> {
}

@Repository("asTipoHoraRepositorio")
interface AsTipoHoraRepositorio extends CatalogoServiceImpl<AsTipoHora, AsTipoHoraPK> {
}

@Repository("asCabPerfHoraRepositorio")
interface AsCabPerfHoraRepositorio extends CatalogoServiceImpl<AsCabPerfHora, AsCabPerfHoraPK> {
}

//Agregado adicional: Sucursal
@Repository("siSucursalRepositorio")
interface SiSucursalRepositorio extends CatalogoServiceImpl<SiSucursal, SiSucursalPK> {
}
