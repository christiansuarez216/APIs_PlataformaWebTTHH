/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.servicios.impl.ImpuestoRentaServiceImpl;

/**
 * 
 */
@Service
public class ImpuestoRentaService
        implements ImpuestoRentaServiceImpl {

    @Override
    public BigDecimal calcularImpuesto(
            BigDecimal baseRentaAnual) {

        if (baseRentaAnual == null) {
            return BigDecimal.ZERO;
        }

        return BigDecimal.ZERO;
    }
}
