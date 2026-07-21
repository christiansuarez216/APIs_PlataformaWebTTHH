/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;

import org.springframework.stereotype.Service;

/**
 * 
 */
@Service
public class VacacionesService {

	private static final BigDecimal ACUMULACION_MENSUAL = new BigDecimal("1.25");

	public BigDecimal generarMes() {

		return ACUMULACION_MENSUAL;
	}
}
