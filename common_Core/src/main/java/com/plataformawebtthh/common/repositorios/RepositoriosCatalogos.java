package com.plataformawebtthh.common.repositorios;

import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.*;

@Service
public class RepositoriosCatalogos {

	@Autowired
	private GeEstadoCivilRepository civilRepo;
	@Autowired
	private GeGeneroRepository generoRepo;
	@Autowired
	private GeLugarGeograficoRepository lugarRepo;
	@Autowired
	private RhCargoRepository cargoRepo;
	@Autowired
	private RhEstrucOrganiRepository estrucRepo;
	@Autowired
	private RhTipoContratoRepository contratoRepo;
	@Autowired
	private RhTituloRepository tituloRepo;
	@Autowired
	private SiSucursalRepository sucursalRepo;
	@Autowired
	private RhEstadoEmpleaRepository estadoRepo;
	@Autowired
	private RhTipoEmpleadoRepository tipoEmpRepo;
	@Autowired
	private GeFormaPagoRepository pagoRepo;
	@Autowired
	private RhSeguroRepository seguroRepo;
	@Autowired
	private RhCondicionRepository condicionRepo;
	@Autowired
	private NoTipoRolRepository tipoRolRepo;
	@Autowired
	private AsCabPerfHoraRepository perfilHoraRepo;

	// --- MÉTODOS DE BÚSQUEDA (Evitan nulos buscando en la lista de activos) ---

	public SiSucursal findSucursalById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return sucursalRepo.findAllActive(idSicom).stream().filter(s -> s.getId().getIdSisuc().equals(id)).findFirst()
				.orElse(null);
	}

	public RhCargo findCargoById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return cargoRepo.findAllActive(idSicom).stream().filter(c -> c.getId().getIdRhcar().equals(id)).findFirst()
				.orElse(null);
	}

	public RhEstrucOrgani findEstructuraById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return estrucRepo.findAllActive(idSicom).stream().filter(e -> e.getId().getIdRheor().equals(id)).findFirst()
				.orElse(null);
	}

	public RhEstadoEmplea findEstadoById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return estadoRepo.findActiveById(idSicom, id).orElse(null);
	}

	public RhTipoContrato findContratoById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return contratoRepo.findAllActive(idSicom).stream().filter(t -> t.getId().getIdRhtco().equals(id)).findFirst()
				.orElse(null);
	}

	public RhTipoEmpleado findTipoEmpById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return tipoEmpRepo.findActiveById(idSicom, id).orElse(null);
	}

	public RhTitulo findTituloById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return tituloRepo.findAllActive(idSicom).stream().filter(t -> t.getId().getIdRhtit().equals(id)).findFirst()
				.orElse(null);
	}

	public GeGenero findGeneroById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return generoRepo.findAllActive(idSicom).stream().filter(g -> g.getId().getIdGegen().equals(id)).findFirst()
				.orElse(null);
	}

	public GeEstadoCivil findEstadoCivilById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return civilRepo.findAllActive(idSicom).stream().filter(e -> e.getId().getIdGeeci().equals(id)).findFirst()
				.orElse(null);
	}

	public GeFormaPago findFormaPagoById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return pagoRepo.findActiveById(idSicom, id).orElse(null);
	}

	public RhSeguro findSeguroById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return seguroRepo.findActiveById(idSicom, id).orElse(null);
	}

	public RhCondicion findCondicionById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return condicionRepo.findActiveById(idSicom, id).orElse(null);
	}

	public GeLugarGeograf findLugarById(Integer idSicom, Integer id) {
		if (id == null)
			return null;
		return lugarRepo.findAllActive(idSicom).stream().filter(l -> l.getId().getIdGelge().equals(id)).findFirst()
				.orElse(null);
	}

	public NoTipoRol findTipoRolById(Integer idSicom, Integer id) {
		if (id == null)
			return null;

		return tipoRolRepo.findActiveById(idSicom, id).orElse(null);
	}

	public AsCabPerfHora findPerfilHorarioById(Integer idSicom, Integer id) {
		if (id == null)
			return null;

		return perfilHoraRepo.findActiveById(idSicom, id).orElse(null);
	}
}

// --- INTERFACES (Deben ir AQUÍ, fuera de la clase principal para que Spring las detecte) ---

@Repository
interface GeEstadoCivilRepository extends JpaRepository<GeEstadoCivil, GeEstadoCivilPK> {
	@Query("SELECT e FROM GeEstadoCivil e WHERE e.id.idSicom = :idSicom AND e.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	List<GeEstadoCivil> findAllActive(@Param("idSicom") Integer idSicom);
}

@Repository
interface GeGeneroRepository extends JpaRepository<GeGenero, GeGeneroPK> {
	@Query("SELECT g FROM GeGenero g WHERE g.id.idSicom = :idSicom AND g.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	List<GeGenero> findAllActive(@Param("idSicom") Integer idSicom);
}

@Repository
interface GeLugarGeograficoRepository extends JpaRepository<GeLugarGeograf, GeLugarGeografPK> {
	@Query("SELECT l FROM GeLugarGeograf l WHERE l.id.idSicom = :idSicom AND l.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	List<GeLugarGeograf> findAllActive(@Param("idSicom") Integer idSicom);
}

@Repository
interface RhCargoRepository extends JpaRepository<RhCargo, RhCargoPK> {
	@Query("SELECT c FROM RhCargo c WHERE c.id.idSicom = :idSicom AND c.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	List<RhCargo> findAllActive(@Param("idSicom") Integer idSicom);
}

@Repository
interface RhEstrucOrganiRepository extends JpaRepository<RhEstrucOrgani, RhEstrucOrganiPK> {
	@Query("SELECT e FROM RhEstrucOrgani e WHERE e.id.idSicom = :idSicom AND e.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	List<RhEstrucOrgani> findAllActive(@Param("idSicom") Integer idSicom);
}

@Repository
interface RhTipoContratoRepository extends JpaRepository<RhTipoContrato, RhTipoContratoPK> {
	@Query("SELECT t FROM RhTipoContrato t WHERE t.id.idSicom = :idSicom AND t.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	List<RhTipoContrato> findAllActive(@Param("idSicom") Integer idSicom);
}

@Repository
interface RhTituloRepository extends JpaRepository<RhTitulo, RhTituloPK> {
	@Query("SELECT t FROM RhTitulo t WHERE t.id.idSicom = :idSicom AND t.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	List<RhTitulo> findAllActive(@Param("idSicom") Integer idSicom);
}

@Repository
interface SiSucursalRepository extends JpaRepository<SiSucursal, SiSucursalPK> {
	@Query("SELECT s FROM SiSucursal s WHERE s.id.idSicom = :idSicom AND s.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	List<SiSucursal> findAllActive(@Param("idSicom") Integer idSicom);
}

@Repository
interface RhEstadoEmpleaRepository extends JpaRepository<RhEstadoEmplea, RhEstadoEmpleaPK> {
	@Query("SELECT e FROM RhEstadoEmplea e WHERE e.id.idSicom = :idSicom AND e.id.idRheem = :idRheem AND e.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	Optional<RhEstadoEmplea> findActiveById(@Param("idSicom") Integer idSicom, @Param("idRheem") Integer idRheem);
}

@Repository
interface RhTipoEmpleadoRepository extends JpaRepository<RhTipoEmpleado, RhTipoEmpleadoPK> {
	@Query("SELECT t FROM RhTipoEmpleado t WHERE t.id.idSicom = :idSicom AND t.id.idRhtem = :idRhtem AND t.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	Optional<RhTipoEmpleado> findActiveById(@Param("idSicom") Integer idSicom, @Param("idRhtem") Integer idRhtem);
}

@Repository
interface GeFormaPagoRepository extends JpaRepository<GeFormaPago, GeFormaPagoPK> {
	@Query("SELECT f FROM GeFormaPago f WHERE f.id.idSicom = :idSicom AND f.id.idGefpg = :idGefpg AND f.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	Optional<GeFormaPago> findActiveById(@Param("idSicom") Integer idSicom, @Param("idGefpg") Integer idGefpg);
}

@Repository
interface RhSeguroRepository extends JpaRepository<RhSeguro, RhSeguroPK> {
	@Query("SELECT s FROM RhSeguro s WHERE s.id.idSicom = :idSicom AND s.id.idRhseg = :idRhseg AND s.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	Optional<RhSeguro> findActiveById(@Param("idSicom") Integer idSicom, @Param("idRhseg") Integer idRhseg);
}

@Repository
interface RhCondicionRepository extends JpaRepository<RhCondicion, RhCondicionPK> {
	@Query("SELECT c FROM RhCondicion c WHERE c.id.idSicom = :idSicom AND c.id.idRhcon = :idRhcon AND c.id.fechaHasta = CAST('2999-12-31 23:59:59' AS timestamp)")
	Optional<RhCondicion> findActiveById(@Param("idSicom") Integer idSicom, @Param("idRhcon") Integer idRhcon);
}

@Repository
interface NoTipoRolRepository extends JpaRepository<NoTipoRol, NoTipoRolPK> {

	@Query("""
			    SELECT n
			    FROM NoTipoRol n
			    WHERE n.id.idSicom = :idSicom
			    AND n.id.idNotro = :idNotro
			    AND n.id.fechaHasta =
			        CAST('2999-12-31 23:59:59' AS timestamp)
			""")
	Optional<NoTipoRol> findActiveById(@Param("idSicom") Integer idSicom, @Param("idNotro") Integer idNotro);
}

@Repository
interface AsCabPerfHoraRepository extends JpaRepository<AsCabPerfHora, AsCabPerfHoraPK> {

	@Query("""
			    SELECT a
			    FROM AsCabPerfHora a
			    WHERE a.id.idSicom = :idSicom
			    AND a.id.idAscph = :idAscph
			    AND a.id.fechaHasta =
			        CAST('2999-12-31 23:59:59' AS timestamp)
			""")
	Optional<AsCabPerfHora> findActiveById(@Param("idSicom") Integer idSicom, @Param("idAscph") Integer idAscph);
}