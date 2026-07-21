package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.math.RoundingMode;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.dto.request.NominaContextoDTO;
import com.plataformawebtthh.servicios.impl.ProvisionServiceImpl;

@Service
public class ProvisionService
        implements ProvisionServiceImpl {

    @Override
    public BigDecimal calcularDecimoTercero(
            NominaContextoDTO contexto) {

        BigDecimal sueldo =
                contexto.getSueldo();

        if (sueldo == null) {
            return BigDecimal.ZERO;
        }

        return sueldo
                .divide(
                        BigDecimal.valueOf(12),
                        2,
                        RoundingMode.HALF_UP);
    }

    @Override
    public BigDecimal calcularDecimoCuarto(
            NominaContextoDTO contexto) {

        BigDecimal salarioBasico =
                new BigDecimal("470.00");

        return salarioBasico
                .divide(
                        BigDecimal.valueOf(12),
                        2,
                        RoundingMode.HALF_UP);
    }

    @Override
    public BigDecimal calcularFondoReserva(
            NominaContextoDTO contexto) {

        BigDecimal sueldo =
                contexto.getSueldo();

        if (sueldo == null) {
            return BigDecimal.ZERO;
        }

        return sueldo
                .multiply(
                        new BigDecimal("0.0833"))
                .setScale(
                        2,
                        RoundingMode.HALF_UP);
    }
}