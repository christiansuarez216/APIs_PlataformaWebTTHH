/**
 * 
 */
package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.math.RoundingMode;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.servicios.impl.IessServiceImpl;

@Service
public class IessService
        implements IessServiceImpl {

    private static final BigDecimal
            APORTE_PERSONAL =
                    new BigDecimal("0.0945");

    @Override
    public BigDecimal calcularAportePersonal(
            BigDecimal baseIess) {

        if (baseIess == null) {
            return BigDecimal.ZERO;
        }

        return baseIess
                .multiply(APORTE_PERSONAL)
                .setScale(
                        2,
                        RoundingMode.HALF_UP);
    }
}

