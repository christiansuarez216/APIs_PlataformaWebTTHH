/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.sql.Timestamp;
import java.time.ZoneId;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.NoAcumuladoProvision;
import com.plataformawebtthh.common.modelos.jpa.NoAcumuladoProvisionPK;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolEmpl;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.repositorios.NoAcumuladoProvisionRepository;
import com.plataformawebtthh.repositorios.NoDetaRolEmplRepository;
import com.plataformawebtthh.servicios.impl.PostNominaProcessorImpl;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class ProvisionPostNominaProcessor implements PostNominaProcessorImpl {

	private final NoAcumuladoProvisionRepository repository;

	private final NoDetaRolEmplRepository nodreRepository;

	private final RepositoriosEntidades repositoriosEntidades;

	@Override
	public void ejecutar(NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

		Integer anio = rol.getFechaFinalNocro().toInstant().atZone(ZoneId.systemDefault()).toLocalDate().getYear();

		List<NoDetaRolEmpl> empleados = nodreRepository.obtenerEmpleadosRol(rol.getId().getIdNocro(),
				rol.getId().getIdSicom(), rol.getId().getFechaHasta());

		for (NoDetaRolEmpl detalle : empleados) {

			procesarEmpleado(detalle, rol, anio, usuario, fechaEjecucion);
		}
	}

	private void crearInicial(NoDetaRolEmpl detalle, NoCabeceraRol rol, Integer anio, String usuario, Timestamp fechaEjecucion) {

		Long id = repository.obtenerSiguienteId();

		NoAcumuladoProvision nuevo = NoAcumuladoProvision.builder()

				.id(NoAcumuladoProvisionPK.builder().idNoacp(id).idSicom(rol.getId().getIdSicom()).fechaHasta(CoreUtils.FECHA_MAXIMA).build())

				.idGecon(detalle.getIdGecon())

				.anioNoacp(anio)

				.decimoTerceroNoacp(detalle.getDecimoTerceroNodre())

				.decimoCuartoNoacp(detalle.getDecimoCuartoNodre())

				.fondoReservaNoacp(detalle.getFondoReservaNodre())

				.usuCreacion(usuario)
				.fechaCreacion(fechaEjecucion)
				.fechaDesde(fechaEjecucion)

				.build();

		repositoriosEntidades.registrarVersionVigente(repository, nuevo);
	}

	private void actualizar(NoAcumuladoProvision actual, NoDetaRolEmpl detalle, NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

		repositoriosEntidades.caducarRegistro(repository, actual, "NOMINA");

		NoAcumuladoProvision nuevaVersion = NoAcumuladoProvision.builder()

				.id(NoAcumuladoProvisionPK.builder().idNoacp(actual.getId().getIdNoacp())
						.idSicom(actual.getId().getIdSicom()).fechaHasta(CoreUtils.FECHA_MAXIMA).build())

				.idGecon(actual.getIdGecon())

				.anioNoacp(actual.getAnioNoacp())

				.decimoTerceroNoacp(actual.getDecimoTerceroNoacp().add(detalle.getDecimoTerceroNodre()))

				.decimoCuartoNoacp(actual.getDecimoCuartoNoacp().add(detalle.getDecimoCuartoNodre()))

				.fondoReservaNoacp(actual.getFondoReservaNoacp().add(detalle.getFondoReservaNodre()))

				.usuCreacion(usuario)
				.fechaCreacion(fechaEjecucion)
				.fechaDesde(fechaEjecucion)

				.build();

		repositoriosEntidades.registrarVersionVigente(repository, nuevaVersion);
	}

	private void procesarEmpleado(NoDetaRolEmpl detalle, NoCabeceraRol rol, Integer anio, String usuario, Timestamp fechaEjecucion) {

		Optional<NoAcumuladoProvision> vigente = repository.obtenerVigente(detalle.getIdGecon(), anio,
				rol.getId().getIdSicom(), rol.getId().getFechaHasta());

		if (vigente.isPresent()) {

			actualizar(vigente.get(), detalle, rol, usuario, fechaEjecucion);

		} else {

			crearInicial(detalle, rol, anio, usuario, fechaEjecucion);
		}
	}
}
