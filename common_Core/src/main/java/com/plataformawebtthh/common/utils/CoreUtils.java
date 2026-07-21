package com.plataformawebtthh.common.utils;

import com.plataformawebtthh.common.excepciones.BusinessException;

import java.sql.Timestamp;
import java.util.Calendar;
import java.util.Date;

import org.springframework.stereotype.Component;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Component
public class CoreUtils {

	public static final Timestamp FECHA_MAXIMA = Timestamp.valueOf("2999-12-31 23:59:59");

	/**
	 * Mapea los nombres de perfiles a niveles numéricos para facilitar la
	 * comparación.
	 */
	private static int obtenerNivel(String nombreRol) {
		if (nombreRol == null)
			return 0;

		switch (nombreRol.toUpperCase().trim()) {
		case "ADMIN":
			return 4;
		case "JEFE_TTHH":
			return 3;
		case "EMP_TTHH":
			return 2;
		case "USER":
			return 1;
		default:
			return 0; // Sin nivel o rol desconocido
		}
	}

	public static void validarJerarquiaRoles(String rolLogueado, String rolADarDeAlta) {
		// 1. Definimos los niveles de poder (A mayor número, más poder)
		int nivelOperador = obtenerNivel(rolLogueado);
		int nivelObjetivo = obtenerNivel(rolADarDeAlta);

		// 2. REGLA DE ORO: El operador solo puede crear/editar roles que estén
		// EXACTAMENTE un nivel por debajo de él.
		// (O puedes cambiar a 'nivelOperador > nivelObjetivo' si quieres total libertad
		// hacia abajo)
		boolean esValido = (nivelOperador - 1 == nivelObjetivo);

		if (!esValido) {
			log.error("Fallo de seguridad: Usuario con rol {} intentó gestionar rol {}", rolLogueado, rolADarDeAlta);
			throw new BusinessException("Restricción de Perfil: Un " + rolLogueado
					+ " no tiene autoridad para gestionar el nivel " + rolADarDeAlta);
		}
	}

	public static String formatearPeriodoNomina(Date fecha) {

		if (fecha == null) {
			return "";
		}

		String[] meses = { "ENERO", "FEBRERO", "MARZO", "ABRIL", "MAYO", "JUNIO", "JULIO", "AGOSTO", "SEPTIEMBRE",
				"OCTUBRE", "NOVIEMBRE", "DICIEMBRE" };

		Calendar cal = Calendar.getInstance();
		cal.setTime(fecha);

		return meses[cal.get(Calendar.MONTH)] + " " + cal.get(Calendar.YEAR);
	}

	public static String formatearPeriodoNomina(Integer anio, Integer mes) {

		String[] meses = { "ENERO", "FEBRERO", "MARZO", "ABRIL", "MAYO", "JUNIO", "JULIO", "AGOSTO", "SEPTIEMBRE",
				"OCTUBRE", "NOVIEMBRE", "DICIEMBRE" };

		if (mes == null || mes < 1 || mes > 12) {
			return String.valueOf(anio);
		}

		return meses[mes - 1] + " " + anio;
	}
}
