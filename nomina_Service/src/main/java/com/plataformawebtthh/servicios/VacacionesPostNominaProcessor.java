/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolEmpl;
import com.plataformawebtthh.common.modelos.jpa.RhSaldoVacacion;
import com.plataformawebtthh.common.modelos.jpa.RhSaldoVacacionPK;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.repositorios.NoDetaRolEmplRepository;
import com.plataformawebtthh.repositorios.RhSaldoVacacionRepository;
import com.plataformawebtthh.servicios.impl.PostNominaProcessorImpl;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class VacacionesPostNominaProcessor implements PostNominaProcessorImpl {

	private final RhSaldoVacacionRepository repository;

	private final NoDetaRolEmplRepository nodreRepository;

	private final VacacionesService vacacionesService;

	private final RepositoriosEntidades repositoriosEntidades;

	@Override
	public void ejecutar(NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

		List<NoDetaRolEmpl> empleados = nodreRepository.obtenerEmpleadosRol(rol.getId().getIdNocro(),
				rol.getId().getIdSicom(), rol.getId().getFechaHasta());

		for (NoDetaRolEmpl detalle : empleados) {

			procesarEmpleado(detalle, rol, usuario, fechaEjecucion);
		}
	}

	private void procesarEmpleado(NoDetaRolEmpl detalle, NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

		Optional<RhSaldoVacacion> vigenteOpt = repository.obtenerVigente(detalle.getIdGecon(), rol.getId().getIdSicom(),
				rol.getId().getFechaHasta());

		if (vigenteOpt.isPresent()) {

			actualizarSaldoExistente(vigenteOpt.get(), rol, usuario, fechaEjecucion);

		} else {

			crearSaldoInicial(detalle, rol, usuario, fechaEjecucion);
		}
	}

	private void crearSaldoInicial(NoDetaRolEmpl detalle, NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

		BigDecimal generados = vacacionesService.generarMes();

		Long id = repository.obtenerSiguienteId();

		RhSaldoVacacion nuevo = RhSaldoVacacion.builder()

				.id(RhSaldoVacacionPK.builder().idRhsav(id).idSicom(rol.getId().getIdSicom()).fechaHasta(CoreUtils.FECHA_MAXIMA).build())

				.idGecon(detalle.getIdGecon())

				.diasGenerados(generados)

				.diasTomados(BigDecimal.ZERO)

				.saldoDias(generados)

				.usuCreacion(usuario)
				.fechaCreacion(fechaEjecucion)
				.fechaDesde(fechaEjecucion)

				.build();

		repositoriosEntidades.registrarVersionVigente(repository, nuevo);
	}

	private void actualizarSaldoExistente(RhSaldoVacacion actual, NoCabeceraRol rol, String usuario, Timestamp fechaEjecucion) {

		repositoriosEntidades.caducarRegistro(repository, actual, "NOMINA");

		BigDecimal nuevosDias = vacacionesService.generarMes();

		RhSaldoVacacion nuevo = RhSaldoVacacion.builder()

				.id(RhSaldoVacacionPK.builder().idRhsav(actual.getId().getIdRhsav())
						.idSicom(actual.getId().getIdSicom()).fechaHasta(CoreUtils.FECHA_MAXIMA).build())

				.idGecon(actual.getIdGecon())

				.diasGenerados(actual.getDiasGenerados().add(nuevosDias))

				.diasTomados(actual.getDiasTomados())

				.saldoDias(actual.getSaldoDias().add(nuevosDias))

				.usuCreacion(usuario)
				.fechaCreacion(fechaEjecucion)
				.fechaDesde(fechaEjecucion)

				.build();

		repositoriosEntidades.registrarVersionVigente(repository, nuevo);
	}
}