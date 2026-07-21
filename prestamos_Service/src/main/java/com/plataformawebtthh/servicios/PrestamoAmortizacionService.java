package com.plataformawebtthh.servicios;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

import com.plataformawebtthh.common.modelos.jpa.NoCabPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamo;
import com.plataformawebtthh.common.modelos.jpa.NoDetPrestamoPK;
import com.plataformawebtthh.common.utils.CoreUtils;
import com.plataformawebtthh.repositorios.CuotaPrestamoRepositorio;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class PrestamoAmortizacionService {

    private final CuotaPrestamoRepositorio cuotaPrestamoRepository;

    /**
     * Genera y guarda la tabla de amortización.
     */
    public List<NoDetPrestamo> generarTablaAmortizacion(
            NoCabPrestamo prestamo,
            String usuarioCreacion) {

        List<NoDetPrestamo> cuotas = new ArrayList<>();

        Integer numeroCuotas =
                prestamo.getNumeroCuotasNocpr();

        BigDecimal montoPrestamo =
                prestamo.getValorPrestamoNocpr();

        LocalDate fechaPrestamo =
                prestamo.getFechaPrestamoNocpr();

        /*
         * Valor base de cuota
         */
        BigDecimal valorCuota =
                montoPrestamo.divide(
                        BigDecimal.valueOf(numeroCuotas),
                        2,
                        RoundingMode.HALF_UP);

        /*
         * Ajuste por redondeo
         */
        BigDecimal acumulado =
                valorCuota.multiply(
                        BigDecimal.valueOf(numeroCuotas));

        BigDecimal diferencia =
                montoPrestamo.subtract(acumulado);

        for (int i = 1; i <= numeroCuotas; i++) {

            Long secuencia =
                    cuotaPrestamoRepository
                            .getNextSequenceValue(
                                    "seq_no_det_prestamo");

            BigDecimal valorCuotaActual =
                    valorCuota;

            /*
             * Última cuota absorbe
             * diferencia de redondeo
             */
            if (i == numeroCuotas &&
                    diferencia.compareTo(BigDecimal.ZERO) != 0) {

                valorCuotaActual =
                        valorCuota.add(diferencia);
            }

            LocalDate fechaVencimiento =
                    fechaPrestamo.plusMonths(i);

            NoDetPrestamo cuota =
                    NoDetPrestamo.builder()
                            .id(
                                    NoDetPrestamoPK.builder()
                                            .idNodpr(secuencia)
                                            .idSicom(prestamo.getId()
                                                    .getIdSicom())
                                            .fechaHasta(CoreUtils.FECHA_MAXIMA)
                                            .build())
                            .idSisuc(prestamo.getIdSisuc())
                            .idNocpr(prestamo.getId()
                                    .getIdNocpr())
                            .numeroCuotaNodpr(i)
                            .fechaVencimientoNodpr(
                                    fechaVencimiento)
                            .valorCuotaNodpr(
                                    valorCuotaActual)
                            .valorPagadoNodpr(
                                    BigDecimal.ZERO)
                            .saldoNodpr(
                                    valorCuotaActual)
                            .estadoNodpr("PEN")
                            .usuCreacion(usuarioCreacion)
                            .fechaCreacion(
                                    new Timestamp(
                                            System.currentTimeMillis()))
                            .fechaDesde(
                                    new Timestamp(
                                            System.currentTimeMillis()))
                            .build();

            cuotas.add(cuota);
        }

        return cuotaPrestamoRepository.saveAll(cuotas);
    }
    
}