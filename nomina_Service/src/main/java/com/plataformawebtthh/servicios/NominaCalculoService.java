/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.dto.ApiResponse;
import com.plataformawebtthh.common.excepciones.BusinessException;
import com.plataformawebtthh.common.modelos.jpa.CoDetComprobante;
import com.plataformawebtthh.common.modelos.jpa.CoPlanCuenta;
import com.plataformawebtthh.common.modelos.jpa.GeContacto;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRolPK;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolEmpl;
import com.plataformawebtthh.common.modelos.jpa.NoDetaRolRubr;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.dto.request.NominaContextoDTO;
import com.plataformawebtthh.dto.request.ResultadoEmpleadoNominaDTO;
import com.plataformawebtthh.dto.response.ComprobanteDetalleResponse;
import com.plataformawebtthh.dto.response.CorridaNominaDetalleResponse;
import com.plataformawebtthh.dto.response.CorridaNominaResponse;
import com.plataformawebtthh.dto.response.NominaEmpleadoDetalleResponse;
import com.plataformawebtthh.dto.response.NominaEmpleadoResponse;
import com.plataformawebtthh.repositorios.CoDetComprobanteRepository;
import com.plataformawebtthh.repositorios.CoPlanCuentaRepository;
import com.plataformawebtthh.repositorios.GeContactoNominaRepository;
import com.plataformawebtthh.repositorios.NoCabeceraRolRepository;
import com.plataformawebtthh.repositorios.NoDetaRolEmplRepository;
import com.plataformawebtthh.repositorios.NoDetaRolRubrRepository;
import com.plataformawebtthh.servicios.impl.NominaCalculoServiceImpl;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

/**
 * 
 */

@Service
@RequiredArgsConstructor
@Transactional
public class NominaCalculoService implements NominaCalculoServiceImpl {

	private final GeContactoNominaRepository empleadoRepository;

	private final NoCabeceraRolRepository cabeceraRepository;

	private final NoDetaRolEmplRepository nodreRepository;

	private final NoDetaRolRubrRepository nodrrRepository;

	private final NominaContextoBuilderService contextoBuilder;

	private final NominaRubroService rubroService;

	private final NoDetaRolEmplGenerator nodreGenerator;

	private final NoDetaRolRubrGenerator nodrrGenerator;

	private final PostNominaService postNominaService;

	private final CoDetComprobanteRepository detalleRepository;

	private final NoCabeceraRolRepository repository;

	private final CoPlanCuentaRepository planCuentaRepository;

	private static final Integer ESTADO_BORRADOR = 1;
	private static final Integer ESTADO_CALCULANDO = 2;
	private static final Integer ESTADO_CALCULADO = 3;
	private static final Integer ESTADO_CERRADO = 4;
	private static final Integer ESTADO_ANULADO = 5;

	@Override
	public void procesarRol(Long idNocro, Integer idSicom, String usuario) {
		Timestamp ahora = new Timestamp(System.currentTimeMillis());

		NoCabeceraRol rol = cabeceraRepository
				.findByIdIdNocroAndIdIdSicomAndIdFechaHasta(idNocro, idSicom, CoreUtils.FECHA_MAXIMA)
				.orElseThrow(() -> new RuntimeException("Rol no existe"));

		rol.setUsuCreacion(usuario);
		rol.setFechaCreacion(ahora);
		rol.setFechaDesde(ahora);

		if (rol.getNoEstadoRol() != null && rol.getNoEstadoRol().esCerrado()) {

			throw new BusinessException("El rol está cerrado");
		}

		List<GeContacto> empleados = empleadoRepository.obtenerEmpleadosNomina(idSicom, CoreUtils.FECHA_MAXIMA);

		BigDecimal totalIngresos = BigDecimal.ZERO;

		BigDecimal totalEgresos = BigDecimal.ZERO;

		BigDecimal totalNeto = BigDecimal.ZERO;

		for (GeContacto empleado : empleados) {
			NominaContextoDTO contexto = contextoBuilder.construir(empleado, rol);
			ResultadoEmpleadoNominaDTO resultado = rubroService.calcular(contexto);

			Long idNodre = nodreRepository.getNextSequenceValue("seq_no_deta_rol_empl");

			NoDetaRolEmpl nodre = nodreGenerator.generar(resultado, rol, idNodre, usuario, ahora);

			nodreRepository.save(nodre);

			List<NoDetaRolRubr> rubros = nodrrGenerator.generar(resultado, nodre, usuario, ahora);

			nodrrRepository.saveAll(rubros);

			totalIngresos = totalIngresos.add(resultado.getTotalIngresos());

			totalEgresos = totalEgresos.add(resultado.getTotalEgresos());

			totalNeto = totalNeto.add(resultado.getTotalNeto());
		}

		try {
			rol.setIdNoesr(ESTADO_CALCULANDO);

			cabeceraRepository.save(rol);

			rol.setCantidadEmpleadosNocro(empleados.size());

			rol.setTotalIngresosNocro(totalIngresos);

			rol.setTotalEgresosNocro(totalEgresos);

			rol.setTotalNetoNocro(totalNeto);

			rol.setIdNoesr(ESTADO_CALCULADO);

			cabeceraRepository.save(rol);

			postNominaService.ejecutar(rol, usuario, ahora);

		} catch (Exception e) {

			rol.setIdNoesr(ESTADO_BORRADOR);

			cabeceraRepository.save(rol);

			throw e;

		}

	}

	@Override
	public Long crearRol(Integer idSicom, Integer idSisuc, Integer anio, Integer mes, String usuario) {
		Timestamp ahora = new Timestamp(System.currentTimeMillis());
		Long idNocro = repository.obtenerSiguienteId();
		LocalDate inicio = LocalDate.of(anio, mes, 1);
		LocalDate fin = inicio.withDayOfMonth(inicio.lengthOfMonth());
		NoCabeceraRol rol = NoCabeceraRol.builder()
				.id(NoCabeceraRolPK.builder().idNocro(idNocro).idSicom(idSicom).fechaHasta(CoreUtils.FECHA_MAXIMA)
						.build())
				.idSisuc(idSisuc).idNotro(1).idNoest(1).idNoesr(1)
				.fechaIniciNocro(Timestamp.valueOf(inicio.atStartOfDay()))
				.fechaFinalNocro(Timestamp.valueOf(fin.atTime(23, 59, 59))).estadoContableNocro("P")
				.totalIngresosNocro(BigDecimal.ZERO).totalEgresosNocro(BigDecimal.ZERO).totalNetoNocro(BigDecimal.ZERO)
				.idCocom(Long.valueOf(0)).cantidadEmpleadosNocro(0).usuCreacion(usuario).fechaCreacion(ahora).fechaDesde(ahora).build();

		repository.save(rol);
		return idNocro;
	}

	private CorridaNominaResponse mapToResponse(NoCabeceraRol entity) {

		return CorridaNominaResponse.builder().idNocro(entity.getId().getIdNocro()).idSicom(entity.getId().getIdSicom())
				.fechaInicio(entity.getFechaIniciNocro()).fechaFin(entity.getFechaFinalNocro())
				.cantidadEmpleados(entity.getCantidadEmpleadosNocro()).ingresos(entity.getTotalIngresosNocro())
				.egresos(entity.getTotalEgresosNocro()).neto(entity.getTotalNetoNocro())
				.estado(entity.getEstadoRol().name()).estadoContable(entity.getEstadoContableDescripcion())
				.contabilizado(entity.isContabilizado()).idComprobante(entity.getIdCocom())
				.periodo(CoreUtils.formatearPeriodoNomina(entity.getFechaIniciNocro()))
				.usuarioCreacion(entity.getUsuCreacion()).fechaCreacion(entity.getFechaCreacion()).build();
	}

	@Override
	public ApiResponse<List<CorridaNominaResponse>> listarCorridas(Integer idSicom) {

		List<NoCabeceraRol> lista = repository.findByIdIdSicomAndIdFechaHastaOrderByIdIdNocroDesc(idSicom,
				CoreUtils.FECHA_MAXIMA);

		List<CorridaNominaResponse> response = lista.stream().map(this::mapToResponse).toList();

		return ApiResponse.success(response, "Corridas consultadas correctamente");
	}

	@Override
	public ApiResponse<CorridaNominaDetalleResponse> obtenerDetalleCorrida(Long idNocro, Integer idSicom) {

		NoCabeceraRol entity = repository
				.findByIdIdNocroAndIdIdSicomAndIdFechaHasta(idNocro, idSicom, CoreUtils.FECHA_MAXIMA)
				.orElseThrow(() -> new BusinessException("No existe la corrida solicitada"));

		CorridaNominaDetalleResponse response = CorridaNominaDetalleResponse.builder()
				.idNocro(entity.getId().getIdNocro()).idSicom(entity.getId().getIdSicom())
				.fechaInicio(entity.getFechaIniciNocro()).fechaFin(entity.getFechaFinalNocro())
				.cantidadEmpleados(entity.getCantidadEmpleadosNocro()).ingresos(entity.getTotalIngresosNocro())
				.egresos(entity.getTotalEgresosNocro()).neto(entity.getTotalNetoNocro())
				.estado(entity.getEstadoRol().name()).estadoContable(entity.getEstadoContableNocro())
				.idComprobante(entity.getIdCocom()).observacion(entity.getObservacionNocro())
				.usuarioCreacion(entity.getUsuCreacion()).fechaCreacion(entity.getFechaCreacion()).build();

		return ApiResponse.success(response, "Detalle consultado correctamente");
	}

	private NominaEmpleadoResponse mapEmpleado(NoDetaRolEmpl e) {

		GeContacto contacto = e.getGeContacto();

		return NominaEmpleadoResponse.builder().idNodre(e.getId().getIdNodre()).idGecon(e.getIdGecon())
				.identificacion(contacto != null ? contacto.getIdentificacGecon() : null)
				.nombreCompleto(contacto != null ? contacto.getNombrComplGecon() : null)
				.ingresos(e.getTotalIngresosNodre()).egresos(e.getTotalEgresosNodre()).neto(e.getTotalNetoNodre())
				.aporteIess(e.getAporteIessNodre()).impuestoRenta(e.getImpuestoRentaNodre())
				.provisiones(e.getTotalProvisionesNodre()).horasExtras(e.getHorasExtraNodre())
				.horasAtraso(e.getHorasAtrasoNodre()).build();
	}

	@Override
	public ApiResponse<List<NominaEmpleadoResponse>> listarEmpleadosCorrida(Long idNocro, Integer idSicom) {

		List<NoDetaRolEmpl> empleados = nodreRepository.findByIdNocroAndIdIdSicomAndIdFechaHasta(idNocro, idSicom,
				CoreUtils.FECHA_MAXIMA);

		List<NominaEmpleadoResponse> response = empleados.stream().map(this::mapEmpleado).toList();

		return ApiResponse.success(response, "Empleados consultados correctamente");
	}

	private NominaEmpleadoDetalleResponse mapRubro(NoDetaRolRubr r) {

		return NominaEmpleadoDetalleResponse.builder().idNodrr(r.getId().getIdNodrr()).idNorub(r.getIdNorub())
				.rubro(r.getNoRubro().getNombreNorub()).tipoMovimiento(r.getTipoMovNodrr())
				.cantidad(r.getCantidadNodrr()).valorUnitario(r.getValorUnitarioNodrr()).valor(r.getValorNodrr())
				.observacion(r.getObservacionNodrr()).build();
	}

	@Override
	public ApiResponse<List<NominaEmpleadoDetalleResponse>> obtenerDetalleEmpleado(
	        Long idNodre,
	        Integer idSicom) {

	    List<NoDetaRolRubr> rubros =
	            nodrrRepository
	                    .findByIdNodreAndIdIdSicomAndIdFechaHastaOrderByOrdenNodrr(
	                            idNodre,
	                            idSicom,
	                            CoreUtils.FECHA_MAXIMA);

	    List<NominaEmpleadoDetalleResponse> response =
	            rubros.stream()
	                    .filter(r ->
	                            r.getNoRubro() != null
	                            && Boolean.TRUE.equals(
	                                    r.getNoRubro().getMostrarRol()))
	                    .map(this::mapRubro)
	                    .toList();

	    return ApiResponse.success(
	            response,
	            "Detalle consultado correctamente");
	}

	private ComprobanteDetalleResponse mapDetalle(CoDetComprobante detalle, Integer idSicom) {

		CoPlanCuenta cuenta = planCuentaRepository
				.findByIdIdCopcuAndIdIdSicomAndIdFechaHasta(detalle.getIdCopcu(), idSicom, CoreUtils.FECHA_MAXIMA)
				.orElse(null);

		return ComprobanteDetalleResponse.builder().idCodco(detalle.getId().getIdCodco()).idCopcu(detalle.getIdCopcu())
				.codigoCuenta(cuenta != null ? cuenta.getCodigoCopcu() : null)
				.nombreCuenta(cuenta != null ? cuenta.getNombreCopcu() : null).debe(detalle.getDebeCodco())
				.haber(detalle.getHaberCodco()).referencia(detalle.getReferenciaCodco()).build();
	}

	@Override
	public ApiResponse<List<ComprobanteDetalleResponse>> obtenerDetalleComprobante(
	        Long idCocom,
	        Integer idSicom) {

	    List<CoDetComprobante> detalles =
	            detalleRepository.findByIdCocomAndIdIdSicomAndIdFechaHasta(
	                    idCocom,
	                    idSicom,
	                    CoreUtils.FECHA_MAXIMA);

	    List<ComprobanteDetalleResponse> response =
	            detalles.stream()
	                    .map(d -> mapDetalle(d, idSicom))
	                    .toList();

	    Map<String, ComprobanteDetalleResponse> agrupado =
	            new LinkedHashMap<>();

	    for (ComprobanteDetalleResponse item : response) {

	        agrupado.compute(
	                item.getCodigoCuenta(),
	                (key, value) -> {

	                    if (value == null) {
	                        return item;
	                    }

	                    value.setDebe(
	                            value.getDebe()
	                                    .add(item.getDebe()));

	                    value.setHaber(
	                            value.getHaber()
	                                    .add(item.getHaber()));

	                    return value;
	                });
	    }

	    return ApiResponse.success(
	            new ArrayList<>(agrupado.values()),
	            "Detalle del comprobante consultado correctamente");
	}
}
