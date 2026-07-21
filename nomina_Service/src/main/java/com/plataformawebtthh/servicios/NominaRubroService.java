/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.excepciones.BusinessException;
import com.plataformawebtthh.common.modelos.emunerados.EstadoRolEnum;
import com.plataformawebtthh.common.modelos.jpa.NoCabeceraRol;
import com.plataformawebtthh.common.modelos.jpa.NoRubro;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.dto.request.NominaContextoDTO;
import com.plataformawebtthh.dto.request.ResultadoEmpleadoNominaDTO;
import com.plataformawebtthh.dto.request.RubroCalculadoDTO;
import com.plataformawebtthh.repositorios.NoRubroRepository;
import com.plataformawebtthh.servicios.impl.NominaRubroServiceImpl;

import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;

/**
 * 
 */

@Service
@RequiredArgsConstructor
@Transactional
public class NominaRubroService implements NominaRubroServiceImpl {

	private final FormulaEngineService formulaEngine;

	private final NominaVariablesBuilder variablesBuilder;

	private final NominaBaseLegalService baseLegalService;

	private final IessService iessService;

	private final ImpuestoRentaService impuestoRentaService;

	private final ProvisionService provisionService;
	
	private final NoRubroRepository rubroRepository;


	@Override
	public ResultadoEmpleadoNominaDTO calcular(
	        NominaContextoDTO contexto) {

	    List<RubroCalculadoDTO> rubros =
	            new ArrayList<>();

	    Map<String, BigDecimal> variables =
	            variablesBuilder.construir(contexto);

	    if (contexto.getRubrosAplicables() == null) {

	        return ResultadoEmpleadoNominaDTO.builder()
	                .empleado(contexto.getEmpleado())
	                .rubros(List.of())
	                .totalIngresos(BigDecimal.ZERO)
	                .totalEgresos(BigDecimal.ZERO)
	                .totalNeto(BigDecimal.ZERO)
	                .build();
	    }

	    List<NoRubro> rubrosOrdenados =
	            contexto.getRubrosAplicables().stream()
	                    .sorted(
	                            Comparator.comparing(
	                                    NoRubro::getOrdenCalculoNorub,
	                                    Comparator.nullsLast(
	                                            Integer::compareTo)))
	                    .toList();

	    validarEstadoRol(
	            contexto.getCabeceraRol());

	    for (NoRubro rubro : rubrosOrdenados) {

	        RubroCalculadoDTO calculado =
	                calcularRubro(
	                        rubro,
	                        contexto,
	                        variables);

	        if (calculado != null) {

	            rubros.add(calculado);

	            if (rubro.getVariableResultadoNorub() != null
	                    && !rubro.getVariableResultadoNorub().isBlank()) {

	                variables.put(
	                        rubro.getVariableResultadoNorub(),
	                        calculado.getValorTotal());
	            }
	        }
	    }

	    BigDecimal baseIess =
	            baseLegalService.calcularBaseIess(
	                    rubros);

	    BigDecimal aporteIess =
	            iessService.calcularAportePersonal(
	                    baseIess);

	    BigDecimal baseRenta =
	            baseLegalService.calcularBaseRenta(
	                    rubros);

	    BigDecimal impuestoRenta =
	            impuestoRentaService.calcularImpuesto(
	                    baseRenta);

	    BigDecimal fondoReserva =
	            provisionService.calcularFondoReserva(
	                    contexto);

	    BigDecimal decimoTercero =
	            provisionService.calcularDecimoTercero(
	                    contexto);

	    BigDecimal decimoCuarto =
	            provisionService.calcularDecimoCuarto(
	                    contexto);

	    BigDecimal provisiones =
	            fondoReserva
	                    .add(decimoTercero)
	                    .add(decimoCuarto);

	    System.out.println("====== RUBROS CONFIGURADOS ======");

	    rubrosOrdenados.forEach(r ->
	        System.out.println(
	            r.getId().getIdNorub()
	            + " - "
	            + r.getCodigoNorub()));
	    
	    Integer idSicom =
	            contexto.getCabeceraRol()
	                    .getId()
	                    .getIdSicom();

	    agregarRubroCalculado(
	            rubros,
	            idSicom,
	            "IESS",
	            aporteIess);

	    agregarRubroCalculado(
	            rubros,
	            idSicom,
	            "RENTA",
	            impuestoRenta);

	    agregarRubroCalculado(
	            rubros,
	            idSicom,
	            "FON_RES",
	            fondoReserva);

	    agregarRubroCalculado(
	            rubros,
	            idSicom,
	            "DEC_13",
	            decimoTercero);

	    agregarRubroCalculado(
	            rubros,
	            idSicom,
	            "DEC_14",
	            decimoCuarto);

	    // Recalcular totales incluyendo
	    // IESS, renta y provisiones

	    BigDecimal ingresos =
	            totalIngresos(rubros);

	    BigDecimal egresos =
	            totalEgresos(rubros);

	    BigDecimal neto =
	            ingresos.subtract(egresos)
	                    .max(BigDecimal.ZERO);
	    
	    System.out.println("====== RUBROS RESULTADO ======");

	    rubros.forEach(r ->
	        System.out.println(
	            r.getCodigo()
	            + " | "
	            + r.getNombre()
	            + " | "
	            + r.getValorTotal()));
	    
	    System.out.println("IESS: " + aporteIess);
	    System.out.println("RENTA: " + impuestoRenta);
	    System.out.println("FON_RES: " + fondoReserva);
	    System.out.println("DEC_13: " + decimoTercero);
	    System.out.println("DEC_14: " + decimoCuarto);

	    return ResultadoEmpleadoNominaDTO.builder()

	            .empleado(
	                    contexto.getEmpleado())

	            .rubros(
	                    rubros)

	            .totalIngresos(
	                    ingresos)

	            .totalEgresos(
	                    egresos)

	            .totalNeto(
	                    neto)

	            .baseIess(
	                    baseIess)

	            .aporteIess(
	                    aporteIess)

	            .baseRenta(
	                    baseRenta)

	            .impuestoRenta(
	                    impuestoRenta)

	            .provisiones(
	                    provisiones)

	            .fondoReserva(
	                    fondoReserva)

	            .decimoTercero(
	                    decimoTercero)

	            .decimoCuarto(
	                    decimoCuarto)

	            .build();
	}
	
	private void agregarRubroCalculado(
	        List<RubroCalculadoDTO> rubros,
	        Integer idSicom,
	        String codigo,
	        BigDecimal valor) {

	    if (valor == null
	            || valor.compareTo(BigDecimal.ZERO) <= 0) {
	        return;
	    }

	    rubroRepository
	            .obtenerPorCodigo(
	                    codigo,
	                    idSicom,
	                    CoreUtils.FECHA_MAXIMA)
	            .ifPresent(r ->
	                    rubros.add(
	                            construir(r, valor)));
	}

	private void validarEstadoRol(NoCabeceraRol rol) {

		if (rol == null || rol.getNoEstadoRol() == null) {
			return;
		}

		EstadoRolEnum estado = rol.getNoEstadoRol().getEstado();

		if (estado == EstadoRolEnum.CERRADO) {

			throw new BusinessException("El rol está cerrado y no puede recalcularse.");
		}

		if (estado == EstadoRolEnum.ANULADO) {

			throw new BusinessException("El rol está anulado.");
		}
	}

	private BigDecimal obtenerValorRubro(List<RubroCalculadoDTO> rubros, String codigo) {

		return rubros.stream().filter(r -> codigo.equals(r.getCodigo())).map(RubroCalculadoDTO::getValorTotal)
				.findFirst().orElse(BigDecimal.ZERO);
	}

	private BigDecimal totalIngresos(List<RubroCalculadoDTO> rubros) {

		return rubros.stream().filter(r -> "I".equals(r.getTipoMovimiento())).map(RubroCalculadoDTO::getValorTotal)
				.reduce(BigDecimal.ZERO, BigDecimal::add);
	}

	private BigDecimal totalEgresos(List<RubroCalculadoDTO> rubros) {

		return rubros.stream().filter(r -> "E".equals(r.getTipoMovimiento())).map(RubroCalculadoDTO::getValorTotal)
				.reduce(BigDecimal.ZERO, BigDecimal::add);
	}

	private RubroCalculadoDTO construir(NoRubro rubro, BigDecimal valor) {

		return RubroCalculadoDTO.builder()

				.idRubro(rubro.getId().getIdNorub())

				.codigo(rubro.getCodigoNorub())

				.nombre(rubro.getNombreNorub())

				.tipoMovimiento(rubro.getNoTipoRubro().getTipoMovimientoNotru())

				.cantidad(BigDecimal.ONE)

				.valorUnitario(valor)

				.valorTotal(valor)

				.aplicaIess(Boolean.TRUE.equals(rubro.getAplicaIessNorub()))

				.aplicaRenta(Boolean.TRUE.equals(rubro.getAplicaRentaNorub()))

				.esProvision(Boolean.TRUE.equals(rubro.getEsProvisionNorub()))

				.build();
	}

	private RubroCalculadoDTO calcularFijo(NoRubro rubro, NominaContextoDTO contexto) {

		BigDecimal valor;

		if ("SUELDO".equals(rubro.getCodigoNorub())) {

			valor = Optional.ofNullable(contexto.getSueldo()).orElse(BigDecimal.ZERO);
		} else {

			valor = Optional.ofNullable(rubro.getValorNorub()).orElse(BigDecimal.ZERO);
		}

		return construir(rubro, valor);
	}

	private RubroCalculadoDTO calcularFormula(NoRubro rubro, Map<String, BigDecimal> variables) {

		BigDecimal valor = formulaEngine.evaluar(rubro.getFormulaNorub(), variables);

		return construir(rubro, valor);
	}

	private RubroCalculadoDTO calcularAsistencia(NoRubro rubro, NominaContextoDTO contexto,
			Map<String, BigDecimal> variables) {

		BigDecimal valor = formulaEngine.evaluar(rubro.getFormulaNorub(), variables);

		return construir(rubro, valor);
	}

	private RubroCalculadoDTO calcularAusentismo(NoRubro rubro, NominaContextoDTO contexto,
			Map<String, BigDecimal> variables) {

		BigDecimal valor = formulaEngine.evaluar(rubro.getFormulaNorub(), variables);

		return construir(rubro, valor);
	}

	private RubroCalculadoDTO calcularPrestamo(NoRubro rubro, NominaContextoDTO contexto) {

		BigDecimal totalPrestamos =

				Optional.ofNullable(contexto.getPrestamos()).orElse(List.of()).stream()

						.map(p -> Optional.ofNullable(p.getValorCuotaNodpr()).orElse(BigDecimal.ZERO))

						.reduce(BigDecimal.ZERO, BigDecimal::add);

		return construir(rubro, totalPrestamos);
	}

	private RubroCalculadoDTO calcularPorcentaje(NoRubro rubro, Map<String, BigDecimal> variables) {

		BigDecimal sueldo = variables.getOrDefault("SUELDO", BigDecimal.ZERO);

		BigDecimal porcentaje = Optional.ofNullable(rubro.getValorNorub()).orElse(BigDecimal.ZERO);

		BigDecimal valor = sueldo.multiply(porcentaje);

		return construir(rubro, valor);
	}

	private RubroCalculadoDTO calcularManual(NoRubro rubro) {

		return construir(rubro, Optional.ofNullable(rubro.getValorNorub()).orElse(BigDecimal.ZERO));
	}

	private RubroCalculadoDTO calcularRubro(NoRubro rubro, NominaContextoDTO contexto,
			Map<String, BigDecimal> variables) {

		if (rubro == null) {
			return null;
		}

		if (rubro.getNoFormaCalculo() == null) {
			return null;
		}

		String codigoForma = rubro.getNoFormaCalculo().getCodigoNofca();

		if (codigoForma == null) {
			return null;
		}

		return switch (codigoForma) {

		case "FIJO" -> calcularFijo(rubro, contexto);

		case "FORMULA" -> calcularFormula(rubro, variables);

		case "ASISTENCIA" -> calcularAsistencia(rubro, contexto, variables);

		case "AUSENTISMO" -> calcularAusentismo(rubro, contexto, variables);

		case "PRESTAMO" -> calcularPrestamo(rubro, contexto);

		case "PORCENTAJE" -> calcularPorcentaje(rubro, variables);

		case "MANUAL" -> calcularManual(rubro);

		default -> null;
		};
	}

}
