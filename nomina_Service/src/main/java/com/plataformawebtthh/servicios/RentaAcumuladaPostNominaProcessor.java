/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.sql.Timestamp;
import java.time.ZoneId;
import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolEmpl;
import com.plataformawebtthh.common.modelos.jpa.RhRentaAcumulada;
import com.plataformawebtthh.common.modelos.jpa.RhRentaAcumuladaPK;
import com.plataformawebtthh.common.repositorios.RepositoriosEntidades;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.repositorios.NoDetaRolEmplRepository;
import com.plataformawebtthh.repositorios.RhRentaAcumuladaRepository;
import com.plataformawebtthh.servicios.impl.PostNominaProcessorImpl;

import lombok.RequiredArgsConstructor;

/**
 * 
 */
@Service
@RequiredArgsConstructor
public class RentaAcumuladaPostNominaProcessor implements PostNominaProcessorImpl {

	private final RhRentaAcumuladaRepository repository;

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

	private void procesarEmpleado(NoDetaRolEmpl detalle, NoCabeceraRol rol, Integer anio, String usuario, Timestamp fechaEjecucion) {

		Optional<RhRentaAcumulada> vigente = repository.obtenerVigente(detalle.getIdGecon(), anio,
				rol.getId().getIdSicom(), rol.getId().getFechaHasta());

		if (vigente.isPresent()) {

			actualizar(vigente.get(), detalle, usuario, fechaEjecucion);

		} else {

			crearInicial(detalle, rol, anio, usuario, fechaEjecucion);
		}
	}

	private void crearInicial(NoDetaRolEmpl detalle, NoCabeceraRol rol, Integer anio, String usuario, Timestamp fechaEjecucion) {

		Long id = repository.obtenerSiguienteId();

		RhRentaAcumulada nuevo = RhRentaAcumulada.builder()

				.id(RhRentaAcumuladaPK.builder().idRhrac(id).idSicom(rol.getId().getIdSicom()).fechaHasta(CoreUtils.FECHA_MAXIMA).build())

				.idGecon(detalle.getIdGecon())

				.anioRhrac(anio)

				.ingresoGravadoRhrac(detalle.getTotalIngresosNodre())

				.aporteIessRhrac(detalle.getAporteIessNodre())

				.baseRentaRhrac(detalle.getBaseRentaNodre())

				.impuestoRetenidoRhrac(detalle.getImpuestoRentaNodre())

				.usuCreacion(usuario)
				.fechaCreacion(fechaEjecucion)
				.fechaDesde(fechaEjecucion)

				.build();

		repositoriosEntidades.registrarVersionVigente(repository, nuevo);
	}

	private void actualizar(RhRentaAcumulada actual, NoDetaRolEmpl detalle, String usuario, Timestamp fechaEjecucion) {

		repositoriosEntidades.caducarRegistro(repository, actual, "NOMINA");

		RhRentaAcumulada nuevaVersion = RhRentaAcumulada.builder()

				.id(RhRentaAcumuladaPK.builder().idRhrac(actual.getId().getIdRhrac())
						.idSicom(actual.getId().getIdSicom()).fechaHasta(CoreUtils.FECHA_MAXIMA).build())

				.idGecon(actual.getIdGecon())

				.anioRhrac(actual.getAnioRhrac())

				.ingresoGravadoRhrac(actual.getIngresoGravadoRhrac().add(detalle.getTotalIngresosNodre()))

				.aporteIessRhrac(actual.getAporteIessRhrac().add(detalle.getAporteIessNodre()))

				.baseRentaRhrac(actual.getBaseRentaRhrac().add(detalle.getBaseRentaNodre()))

				.impuestoRetenidoRhrac(actual.getImpuestoRetenidoRhrac().add(detalle.getImpuestoRentaNodre()))

				.usuCreacion(usuario)
				.fechaCreacion(fechaEjecucion)
				.fechaDesde(fechaEjecucion)

				.build();

		repositoriosEntidades.registrarVersionVigente(repository, nuevaVersion);
	}
}