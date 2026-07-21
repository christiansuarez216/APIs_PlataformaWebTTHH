/**
 * 
 */
package com.plataformawebtthh.servicios.impl;

/**
 * 
 */

import java.math.BigDecimal;

import com.plataformawebtthh.dto.request.NominaContextoDTO;

public interface ProvisionServiceImpl {

    BigDecimal calcularDecimoTercero(
            NominaContextoDTO contexto);

    BigDecimal calcularDecimoCuarto(
            NominaContextoDTO contexto);

    BigDecimal calcularFondoReserva(
            NominaContextoDTO contexto);

}