/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.constantes.NominaVariables;
import com.plataformawebtthh.dto.request.NominaContextoDTO;

/**
 * 
 */
@Service
public final class NominaVariablesBuilder {
	private static final BigDecimal ZERO = BigDecimal.ZERO;

	public static final String SUELDO = "SUELDO";

	public static final String HORAS_EXTRA_50 = "HORAS_EXTRA_50";

	public static final String HORAS_ATRASO = "HORAS_ATRASO";

	public static final String PRESTAMOS = "PRESTAMOS";

	public static final String BONO_ALIM = "BONO_ALIM";

	public static final String INGRESOS = "INGRESOS";

	public static final String EGRESOS = "EGRESOS";

	public static final String BASE_IESS = "BASE_IESS";

	public static final String APORTE_IESS = "APORTE_IESS";

	public static final String BASE_RENTA = "BASE_RENTA";

	public static final String IMPUESTO_RENTA = "IMPUESTO_RENTA";

	public Map<String, BigDecimal> construir(NominaContextoDTO contexto) {

		Map<String, BigDecimal> vars = new HashMap<>();

		vars.put(NominaVariables.SUELDO, Optional.ofNullable(contexto.getSueldo()).orElse(ZERO));

		vars.put(HORAS_EXTRA_50, calcularHorasExtras(contexto));

		vars.put(HORAS_ATRASO, calcularAtrasos(contexto));

		vars.put(NominaVariables.PRESTAMOS, calcularPrestamos(contexto));

		vars.put(BONO_ALIM, obtenerBonoAlimentacion(contexto));

		vars.put(NominaVariables.APORTE_IESS, BigDecimal.ZERO);

		vars.put(NominaVariables.IMPUESTO_RENTA, BigDecimal.ZERO);

		return vars;
	}

	private BigDecimal calcularHorasExtras(NominaContextoDTO contexto) {

		return BigDecimal.ZERO;
	}

	private BigDecimal calcularAtrasos(NominaContextoDTO contexto) {

		return BigDecimal.valueOf(Optional.ofNullable(contexto.getAusentismos()).orElse(List.of()).size());
	}

	private BigDecimal obtenerBonoAlimentacion(NominaContextoDTO contexto) {

		return Optional.ofNullable(contexto.getRubrosFijos()).orElse(List.of()).stream()
				.flatMap(r -> r.getNoDetRubrFijos().stream())
				.filter(d -> d.getNoRubro() != null && "BONO_ALIM".equals(d.getNoRubro().getCodigoNorub()))
				.map(d -> Optional.ofNullable(d.getValorNodrf()).orElse(ZERO)).reduce(ZERO, BigDecimal::add);
	}

	private BigDecimal calcularPrestamos(NominaContextoDTO contexto) {

		return Optional.ofNullable(contexto.getPrestamos()).orElse(List.of()).stream()
				.map(p -> Optional.ofNullable(p.getValorCuotaNodpr()).orElse(ZERO)).reduce(ZERO, BigDecimal::add);
	}
}
